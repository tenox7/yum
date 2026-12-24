#!/bin/bash
# Makes the yum/dnf repository again from the newest release of each project,
# signs the packages and the metadata, and (with "push") publishes it as one commit.
# Run on the Mac. Needs: gh, docker, and gpg with the secret key "tenox7 packages".
set -euo pipefail
cd "$(dirname "$0")"

PROJECTS="tenox7/neopine"
KEY="tenox7 packages"
TOOLS=tenox7-yum-tools

if [ "${1:-}" = push ]; then
	git checkout -q --orphan new
	git add -A
	git commit -q -m "${2:-update}" -m "Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>"
	git branch -M new main
	git push -f origin main
	exit
fi

rm -rf packages repodata
mkdir packages
for p in $PROJECTS; do
	gh release download -R "$p" -p '*.rpm' -D packages
done

# The tools of Enterprise Linux 9: what they write, old and new systems read.
docker build -q -t $TOOLS - >/dev/null <<'DOCKER'
FROM almalinux:9
RUN dnf install -y createrepo_c rpm-sign gnupg2 && dnf clean all
DOCKER

# The secret key goes in through a pipe, to a container with no network.
gpg --batch --export-secret-keys "$KEY" |
	docker run --rm -i --network none -v "$PWD":/repo -w /repo -e KEY="$KEY" $TOOLS sh -ec '
		export GNUPGHOME=$(mktemp -d)
		gpg --batch --quiet --import
		rpmsign --define "_gpg_name $KEY" --addsign packages/*.rpm
		createrepo_c --quiet .
	'

gpg --batch --yes -u "$KEY" --detach-sign --armor repodata/repomd.xml
gpg --armor --export "$KEY" > key.asc
touch .nojekyll
ls packages
