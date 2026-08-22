.PHONY: install uninstall update clean stats test

PREFIX ?= $(HOME)/.local
BIN_DIR = $(PREFIX)/bin
CONFIG_DIR = $(HOME)/.config

install:
	@echo "🔧 Installing BlackArch Obsidian..."
	@bash scripts/install.sh

uninstall:
	@echo "🗑️  Uninstalling BlackArch Obsidian..."
	@rm -f $(BIN_DIR)/blackarch-obsidian
	@rm -f $(CONFIG_DIR)/kitty/blackarch-obsidian.conf
	@echo "✅ Removed. Data kept at $(CONFIG_DIR)/blackarch-obsidian/"

update:
	@echo "🔄 Updating BlackArch Obsidian..."
	@git pull
	@$(MAKE) install

clean:
	@echo "🧹 Cleaning cache..."
	@rm -f $(CONFIG_DIR)/blackarch-obsidian/cache/tools.db
	@rm -f $(CONFIG_DIR)/blackarch-obsidian/cache/history
	@rm -f $(CONFIG_DIR)/blackarch-obsidian/cache/favorites

stats:
	@blackarch-obsidian --stats

test:
	@echo "🧪 Running tests..."
	@bash -n bin/blackarch-obsidian
	@bash -n lib/core.sh
	@bash -n lib/categories.sh
	@bash -n lib/filters.sh
	@bash -n lib/preview.sh
	@bash -n lib/actions.sh
	@bash -n lib/ui.sh
	@echo "✅ All scripts syntax OK"
