REGISTRY  ?= ghcr.io/kovah/docker-images
PLATFORMS ?= linux/amd64,linux/arm64
# Default is to build and push. For a local build use a single platform and
# load the image into Docker, e.g. make php-8.5-prod PLATFORMS=linux/arm64 OUTPUT=--load
OUTPUT    ?= --push

PHP_VERSIONS := 8.3 8.4 8.5 8.6

PHP_PROD   := $(addprefix php-,$(addsuffix -prod,$(PHP_VERSIONS)))
PHP_DEV    := $(addprefix php-,$(addsuffix -dev,$(PHP_VERSIONS)))
PHP_GROUPS := $(addprefix php-,$(PHP_VERSIONS))

BUILD = docker buildx build $(OUTPUT) --platform "$(PLATFORMS)"

.DEFAULT_GOAL := help
.PHONY: help all php php-prod php-dev runner $(PHP_GROUPS) $(PHP_PROD) $(PHP_DEV)

help:
	@echo "Usage: make <target> [PLATFORMS=...] [OUTPUT=...]"
	@echo ""
	@echo "Single images:"
	@echo "  php-<version>-prod   e.g. php-8.5-prod  -> $(REGISTRY)/php:8.5"
	@echo "  php-<version>-dev    e.g. php-8.5-dev   -> $(REGISTRY)/php:8.5-dev"
	@echo "  runner                                  -> $(REGISTRY)/actions-runner:latest"
	@echo ""
	@echo "Groups:"
	@echo "  php-<version>        prod and dev image of one PHP version ($(PHP_VERSIONS))"
	@echo "  php-prod, php-dev    all prod or all dev images"
	@echo "  php                  all PHP images"
	@echo "  all                  all PHP images and the runner"
	@echo ""
	@echo "By default images are built for $(PLATFORMS) and pushed."

all: php runner

php: php-prod php-dev

php-prod: $(PHP_PROD)

php-dev: $(PHP_DEV)

$(PHP_GROUPS): php-%: php-%-prod php-%-dev

$(PHP_PROD): php-%-prod:
	$(BUILD) -f php-prod/$*.Dockerfile -t $(REGISTRY)/php:$* .

$(PHP_DEV): php-%-dev:
	$(BUILD) -f php-dev/$*.Dockerfile -t $(REGISTRY)/php:$*-dev .

runner:
	$(BUILD) -f actions-runner/latest.Dockerfile -t $(REGISTRY)/actions-runner:latest .
