# Docker Images

Included packages/modules:

- SQLite, MariaDB Client, PostgreSQL Client
- Composer, Git
- PHP
  - PDO: SQLite, MySQL, Postgres
  - Redis
  - GD with JPEG, PNG, Webp, Avif
  - non-standard modules: Intl, Pcntl, BCMath, Zip

## Available Images

- PHP 8 Development (including xDebug, PCov)
  - v8.3 (ghcr.io/kovah/docker-images/php:8.3-dev)
  - v8.4 (ghcr.io/kovah/docker-images/php:8.4-dev)
  - v8.5 (ghcr.io/kovah/docker-images/php:8.5-dev)
  - v8.6 (ghcr.io/kovah/docker-images/php:8.6-dev), without xDebug and PCov until they support PHP 8.6
- PHP 8 Development
  - v8.3 (ghcr.io/kovah/docker-images/php:8.3)
  - v8.4 (ghcr.io/kovah/docker-images/php:8.4)
  - v8.5 (ghcr.io/kovah/docker-images/php:8.5)
  - v8.6 (ghcr.io/kovah/docker-images/php:8.6)
- GitHub Actions Runner with Ansible
  - Latest stable Debian with the latest stable Node, Python and Ansible
  - latest (ghcr.io/kovah/docker-images/actions-runner:latest)

## Build steps

Images are built with `make` and pushed to the registry for `linux/amd64` and `linux/arm64`. Run `make` to see all targets.

```bash
# One image
make php-8.5-prod          # php:8.5
make php-8.5-dev           # php:8.5-dev
make runner                # actions-runner:latest

# Prod and dev image of one PHP version
make php-8.5

# Groups
make php-prod              # all prod images
make php-dev               # all dev images
make php                   # all PHP images
make all                   # all PHP images and the runner
```

### Local build

Pushing is the default. To build a single image for your own machine without pushing, load it into Docker:

```bash
make php-8.5-prod PLATFORMS=linux/arm64 OUTPUT=--load
```

`REGISTRY` can be overridden the same way.

To add a new PHP version, create the Dockerfiles and ini files, then add the version to `PHP_VERSIONS` in the `Makefile`.
