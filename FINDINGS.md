<!-- DRAFT by Claude; Orion to re-check and reword. -->
# What I ran into (2026-12-09, Zarf v1.1.0)

1. **The tag got reused, so the cluster kept running an old image.** I rebuilt the image under the same tag. The node already had
   that tag cached, so the Job kept running the old image (the one without the DB). Lesson: give every rebuilt artifact a new,
   immutable tag (here: the DB date) or pin by digest. `zarf dev lint` does warn "Image not pinned with digest".
2. **Template markers survive `zarf dev upgrade`.** After upgrading `zarf.yaml` to v1beta1, `###ZARF_PKG_TMPL_VERSION###` was still in
   `metadata.version`. `zarf package create --set VERSION=0.1.0` printed no warning and wrote
   `zarf-package-...-###ZARF_PKG_TMPL_VERSION###.tar.zst`. The migration guide does say templates move to `zarf dev template`,
   but neither command flags the leftover marker or the unused `--set`. Possible upstream issue (no existing one found).
3. **Verifying Zarf's own init package needs an identity the docs don't give.** `zarf tools download-init` warns
   "package signature not verified; continuing". The signer is
   `.github/workflows/publish-v1beta1-init-package.yml@refs/tags/v1.1.0`, which I had to read from the certificate in the bundle.
   Already reported upstream: zarf-dev/zarf#5743.
4. **A scanner is only as offline as its data.** OSV-Scanner offline mode needs the DB at `<cache>/osv-scalibr/<Ecosystem>/all.zip`;
   with the wrong layout it prints "no offline version of the OSV database is available" and still reports 0 vulnerabilities.
   A wrong layout looks exactly like a clean result. That's why the DB snapshot date and hash ship as release evidence.
