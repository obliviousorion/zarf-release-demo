# What I ran into (2026-12-09, Zarf v1.1.0)

1. **Reusing an image tag made the cluster run a stale image.** When I rebuilt the image with the same tag, the node already had the older version cached, so the Job kept running the old image (the one without the vuln DB). Using a fresh tag per build (here, the DB snapshot date) or pinning by digest avoids this; `zarf dev lint` also flags it with `"Image not pinned with digest"`.

2. **`zarf dev upgrade` leaves old template markers behind.** After upgrading `zarf.yaml` to `v1beta1`, `###ZARF_PKG_TMPL_VERSION###` was still sitting in `metadata.version`. Running `zarf package create --set VERSION=0.1.0` printed no warning and just wrote `zarf-package-...-###ZARF_PKG_TMPL_VERSION###.tar.zst`. The migration guide mentions templates moved to `zarf dev template`, but neither command warns about the leftover marker or the unused `--set` flag. I didn't find an existing issue for this, so I plan to file one upstream.

3. **Zarf's init package doesn't match the documented signer.** `zarf tools download-init` prints `"package signature not verified; continuing"`. The docs say to expect `release.yml`, so I had to inspect the certificate inside the bundle to find the real signer: `.github/workflows/publish-v1beta1-init-package.yml@refs/tags/v1.1.0`. This is already tracked upstream in zarf-dev/zarf#5743.

4. **A misplaced offline DB looks like a clean scan.** In offline mode, OSV-Scanner expects the database at `<cache>/osv-scalibr/<Ecosystem>/all.zip`. When the folder layout didn't match, it printed `"no offline version of the OSV database is available"` and still reported 0 vulnerabilities, which is easy to mistake for a clean result. That's why I'm shipping the DB snapshot date and hash alongside the release as evidence.
