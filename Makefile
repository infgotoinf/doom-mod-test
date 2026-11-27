.PHONY: build run clean help


# === Project configuration ===
# --- Variables ---
PROJECT_NAME ?= welcome
BUILD_DIR    ?= build
SRC_DIR      ?= src
# WARNING: WAD must be added to your launcher folder.
# For example on my system for UZDoom its ~/.local/share/games/uzdoom/
IWAD         ?= freedoom2.wad
LAUNCHER     ?= uzdoom


# Makefile targets
all: help

build:
	mkdir -p $(BUILD_DIR)
	cd $(SRC_DIR) && zip $(PROJECT_NAME).pk3 ./* -r
	mv $(SRC_DIR)/$(PROJECT_NAME).pk3 $(BUILD_DIR)/.

run: build
	$(LAUNCHER) -iwad $(IWAD) -file $(BUILD_DIR)/$(PROJECT_NAME).pk3

clean:
	rm -rf $(BUILD_DIR)

help:
	@echo "Usage:"
	@echo "  make <COMMAND> [VARIABLE=VALUE]"
	@echo ""
	@echo "Targets:"
	@echo "  build  Build project"
	@echo "  run    Build and run executable"
	@echo "  clean  Remove build folder"
	@echo "  help   Prints this message"
	@echo ""
	@echo "Variables:"
	@echo "  PROJECT_NAME  The name of execautable"
	@echo "                Current value: $(PROJECT_NAME)"
	@echo ""
	@echo "  BUILD_DIR     Directory where the project will be built"
	@echo "                Current value: $(BUILD_DIR)"
	@echo ""
	@echo "  SRC_DIR       Directory with contents of the mod"
	@echo "                Current value: $(SRC_DIR)"
	@echo ""
	@echo "  IWAD          Directory with .WAD file for DOOM"
	@echo "                Current value: $(IWAD)"
	@echo ""
	@echo "  LAUNCHER      DOOM launcher"
	@echo "                Current value: $(LAUNCHER)"
	@echo ""
	@echo "Examples:"
	@echo "  make build"
	@echo "  make run"
	@echo "  make run IWAD=./freedoom2.wad"
	@echo "  make run IWAD=./freedoom2.wad LAUNCHER=gzdoom"
	@echo "  make clean"
