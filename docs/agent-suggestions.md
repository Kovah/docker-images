# Agent Suggestions

### xdebug and pcov are installed but never enabled in dev images
- **Problem/Suggestion:** all dev Dockerfiles run `pecl install redis pcov xdebug`, but `docker-php-ext-enable` only lists `intl pcntl zip bcmath redis`. The README says the dev images include xDebug and PCov. If they are meant to be on by default, they are off.
- **Workaround:** none.
- **Suggested fix:** confirm the intent. Either enable them, or document that users must enable them at runtime.

### No CI and a bare Renovate config
- **Problem/Suggestion:** images are built by hand (README commands). `renovate.json` only has the schema line, and version pins in the Dockerfiles and the fnox checksums are bumped by hand. `composer:latest` is not pinned.
- **Workaround:** none.
- **Suggested fix:** add `"extends": ["config:recommended"]` to Renovate, and consider pinning the composer image.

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
