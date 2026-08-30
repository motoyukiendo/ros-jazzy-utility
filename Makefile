ENV_DIR := ./docker/
SERVICE := ros2-jazzy-utility
PROJECT := rosenv
COMPOSE_FILES := -f compose.yml \
	$$( [ "$$RUNTIME_ENV" = "wsl" ] && echo "-f compose.wsl.yml" ) \
	$$( [ "$$USE_GPU" = "ON" ] && echo "-f compose.gpu.yml" ) \
	-f compose.$${NETWORK_MODE}.yml

MAKEFLAGS += --no-print-directory

.PHONY: _check-env _update-env up-host up-bridge exec stop build \
        _compose-up _compose-exec _compose-stop _compose-build _compose-logs

_check-env:
	@cd $(ENV_DIR) && \
	set -a && . ./.env && set +a && \
	[ "$$RUNTIME_ENV" = "linux" ] || [ "$$RUNTIME_ENV" = "wsl" ] || { echo "RUNTIME_ENV is invalid."; exit 1; } && \
	[ "$$USE_GPU" = "ON" ] || [ "$$USE_GPU" = "OFF" ] || { echo "USE_GPU is invalid."; exit 1; }

_update-env:
	@cd $(ENV_DIR) && \
	sed -i -e 's/UID=.*$$/UID='`id -u`'/g' .env && \
	sed -i -e 's/GID=.*$$/GID='`id -g`'/g' .env && \
	sed -i -e 's/GID_AUDIO=.*$$/GID_AUDIO='`getent group audio | cut -d: -f3`'/g' .env && \
	sed -i -e 's/GID_DIALOUT=.*$$/GID_DIALOUT='`getent group dialout | cut -d: -f3`'/g' .env && \
	sed -i -e 's/GID_VIDEO=.*$$/GID_VIDEO='`getent group video | cut -d: -f3`'/g' .env && \
	sed -i -e 's/GID_RENDER=.*$$/GID_RENDER='`getent group render | cut -d: -f3`'/g' .env && \
	sed -i -e 's/GID_I2C=.*$$/GID_I2C='`getent group i2c | cut -d: -f3`'/g' .env

up-host:
	@cd $(ENV_DIR) && \
	export NETWORK_MODE=host && \
	sed -i -e "s/NETWORK_MODE=.*$$/NETWORK_MODE=$$NETWORK_MODE/g" .env
	@$(MAKE) _update-env
	@$(MAKE) _check-env
	@$(MAKE) _compose-up

up-bridge:
	@cd $(ENV_DIR) && \
	export NETWORK_MODE=bridge && \
	sed -i -e "s/NETWORK_MODE=.*$$/NETWORK_MODE=$$NETWORK_MODE/g" .env
	@$(MAKE) _update-env
	@$(MAKE) _check-env
	@$(MAKE) _compose-up

exec:
	@$(MAKE) _check-env
	@$(MAKE) _compose-exec

stop:
	@$(MAKE) _check-env
	@$(MAKE) _compose-stop

build:
	@$(MAKE) _update-env
	@$(MAKE) _check-env
	@$(MAKE) _compose-build

_compose-up:
	@cd $(ENV_DIR) && \
	set -a && . ./.env && set +a && \
	PWD=$$(pwd) docker compose $${COMPOSE_FILES} -p $(PROJECT) up -d
# 	PWD=$$(pwd) docker compose $${COMPOSE_FILES} -p $(PROJECT) up

_compose-exec:
	@cd $(ENV_DIR) && \
	set -a && . ./.env && set +a && \
	PWD=$$(pwd) docker compose $${COMPOSE_FILES} -p $(PROJECT) exec $(SERVICE) /bin/bash

_compose-stop:
	@cd $(ENV_DIR) && \
	set -a && . ./.env && set +a && \
	PWD=$$(pwd) docker compose $${COMPOSE_FILES} -p $(PROJECT) stop

_compose-build:
	@cd $(ENV_DIR) && \
	set -a && . ./.env && set +a && \
	PWD=$$(pwd) docker compose $${COMPOSE_FILES} build
	# PWD=$$(pwd) docker compose $${COMPOSE_FILES} build --no-cache

_compose-logs:
	@cd $(ENV_DIR) && \
	set -a && . ./.env && set +a && \
	PWD=$$(pwd) docker compose $${COMPOSE_FILES} -p $(PROJECT) logs -f
