# Agent Suggestions

### xdebug and pcov are installed but never enabled in dev images
- **Problem/Suggestion:** all dev Dockerfiles run `pecl install redis pcov xdebug`, but `docker-php-ext-enable` only lists `intl pcntl zip bcmath redis`. The README says the dev images include xDebug and PCov. If they are meant to be on by default, they are off.
- **Workaround:** none.
- **Suggested fix:** confirm the intent. Either enable them, or document that users must enable them at runtime.

### Two dependency bots, and no CI
- **Problem/Suggestion:** images are built by hand (README commands). The repo now has both `renovate.json` (only the schema line, so effectively unused) and `.github/dependabot.yml`. Running both on one repo is confusing. Dependabot cannot see the fnox version or its checksums, apt packages, or pecl extensions.
- **Workaround:** fnox is bumped by hand, including both SHA256 values.
- **Suggested fix:** pick one bot. If Renovate is chosen, a regex manager can track fnox, otherwise delete `renovate.json`.

### PHP 8.6 images: xdebug and pcov missing, base image is ZTS
- **Problem/Suggestion:** `php:8.6.1-fpm` has no `pecl`, so the 8.6 images install redis with PIE. xdebug 3.5.3 requires PHP <8.6 and pcov 1.0.12 does not compile on 8.6, so `php-dev/8.6.Dockerfile` ships without them. The 8.6 base image is also a ZTS (thread-safe) build, while 8.5 is NTS. The PIE binary stays in the final image.
- **Workaround:** dev 8.6 has redis only. The README says so.
- **Suggested fix:** add `pie install xdebug/xdebug pecl/pcov` to the dev image once both support 8.6 (see the TODO in the Dockerfile). Decide if ZTS is acceptable for php-fpm.

### README labels the prod images as "Development"
- **Problem/Suggestion:** in `README.md`, the second list "PHP 8 Development" (tags without `-dev`) should say Production.
- **Workaround:** none.
- **Suggested fix:** rename the heading.

### Vault install prints a setcap warning in the runner build
- **Problem/Suggestion:** during the actions-runner build, the vault package post-install script prints `setcap: command not found`. The build still succeeds. It only means vault does not get the mlock capability.
- **Workaround:** none, the warning is harmless for CLI use.
- **Suggested fix:** add `libcap2-bin` to the apt install list if the warning bothers you, or leave it as is.

### Runner image is only tested on the build machine's architecture
- **Problem/Suggestion:** the image is published for amd64 and arm64, but a local build only exercises one. The fnox checksums for the other architecture come from the GitHub release digests and are not run locally.
- **Workaround:** none.
- **Suggested fix:** when publishing, run a smoke test (`node --version`, `fnox --version`) on both architectures, or add a build and test CI job.
