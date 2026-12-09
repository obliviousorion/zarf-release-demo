#!/bin/sh
# Download the OSV Go vulnerability database into the layout OSV-Scanner v2 expects for offline scans
# (<cache dir>/osv-scalibr/<Ecosystem>/all.zip) and record its SHA-256 + fetch time.
set -eu
mkdir -p db/osv-scalibr/Go
curl -fsSL -o db/osv-scalibr/Go/all.zip https://osv-vulnerabilities.storage.googleapis.com/Go/all.zip
chmod -R a+rX db
{ date -u +%Y-%m-%dT%H:%M:%SZ; sha256sum db/osv-scalibr/Go/all.zip; } > db/SNAPSHOT
cat db/SNAPSHOT
