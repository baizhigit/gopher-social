# include .envrc
# MIGRATIONS_PATH = ./cmd/migrate/migrations

ARCH := $(shell dpkg --print-architecture)
MKFILE_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
ROOT_DIR := $(dir $(MKFILE_PATH))
BIN_DIR := $(ROOT_DIR)bin
AIR := $(BIN_DIR)/air

AIR_VERSION := v1.65.0

.PHONY: print-var
print-var:
	@echo $(ARCH)
	@echo $(MKFILE_PATH)
	@echo $(ROOT_DIR)
	@echo $(BIN_DIR)
	@echo $(DIRENV)


.PHONY: air-install
air-install:
	echo '📦 Installing air...'
	GOBIN=$(BIN_DIR) go install github.com/air-verse/air@$(AIR_VERSION)

# Init air (.air.toml file)
.PHONY: air-init
air-init:
	$(AIR) init

.PHONY: air-run
air-run:
	$(AIR)




.PHONY: migrate-create
migration:
	@migrate create -seq -ext sql -dir $(MIGRATIONS_PATH) $(filter-out $@,$(MAKECMDGOALS))

.PHONY: migrate-up
migrate-up:
	@migrate -path=$(MIGRATIONS_PATH) -database=$(DB_ADDR) up

.PHONY: migrate-down
migrate-down:
	@migrate -path=$(MIGRATIONS_PATH) -database=$(DB_ADDR) down $(filter-out $@,$(MAKECMDGOALS))