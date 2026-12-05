#!/bin/sh
set -eu

root="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
repo="Mabec-games/Tekken-3-for-Linux"
bundle="$root/flatpak/Tekken_3_for_Linux-x86_64.flatpak"
notes="$root/flatpak/release-notes.md"
[ -s "$bundle" ] || { echo "Missing Flatpak bundle: $bundle" >&2; exit 1; }

work="$(mktemp -d)"
# Only published releases with an AppImage qualify. Do not create a new version.
gh api --paginate --slurp "repos/$repo/releases?per_page=100" > "$work/releases.json"
python3 - "$work" "$notes" <<'PY'
import json
import sys
from pathlib import Path

work = Path(sys.argv[1])
releases = [release for page in json.loads((work / 'releases.json').read_text())
            for release in page
            if not release['draft'] and any(
                asset['name'].lower().endswith('.appimage')
                for asset in release.get('assets', []))]
if not releases:
    raise SystemExit('No published release containing an AppImage was found; nothing uploaded.')
release = max(releases, key=lambda item: item.get('published_at') or '')
begin = '<!-- tekken3-flatpak-start -->'
end = '<!-- tekken3-flatpak-end -->'
body = release.get('body') or ''
section = begin + '\n' + Path(sys.argv[2]).read_text().strip() + '\n' + end
if begin in body:
    if end not in body:
        raise SystemExit('Incomplete Flatpak release-note markers; nothing uploaded.')
    start = body.index(begin)
    stop = body.index(end, start) + len(end)
    body = body[:start] + section + body[stop:]
else:
    body = body.rstrip() + '\n\n' + section + '\n'
(work / 'tag').write_text(release['tag_name'])
(work / 'body.md').write_text(body)
(work / 'url').write_text(release['html_url'])
print('Target release:', release['tag_name'], release['html_url'])
PY

tag="$(cat "$work/tag")"
# No --clobber: an existing asset is never silently overwritten.
gh release upload "$tag" "$bundle" --repo "$repo"
gh release edit "$tag" --repo "$repo" --notes-file "$work/body.md"
echo "Flatpak uploaded and release notes updated: $(cat "$work/url")"
