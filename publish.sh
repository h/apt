#!/bin/sh
# Add .deb files to this apt repository, re-sign its index, commit and push.
# Usage: ./publish.sh PACKAGE.deb...
set -e
KEY=D0AD124789C29240C4EA55408A0BACD594D8A255   # signing key fingerprint; its public half is key.asc

[ $# -gt 0 ] || { echo "usage: $0 PACKAGE.deb..." >&2; exit 2; }
for deb; do cp -- "$deb" "$(dirname "$0")/"; done
cd "$(dirname "$0")"

apt-ftparchive packages . > Packages
gzip -9nkf Packages
# The old Release must not be in the directory while the new one is generated,
# or apt-ftparchive lists it among the files it checksums.
rm -f Release InRelease Release.gpg
tmp=$(mktemp)
apt-ftparchive -o APT::FTPArchive::Release::Origin=h release . > "$tmp"
mv "$tmp" Release && chmod 644 Release
gpg --batch --yes --local-user "$KEY" --clearsign -o InRelease Release
gpg --batch --yes --local-user "$KEY" --detach-sign --armor -o Release.gpg Release

git add -- *.deb Packages Packages.gz Release InRelease Release.gpg
git commit -m "Publish $(for deb; do basename "$deb"; done | tr '\n' ' ')"
git push
