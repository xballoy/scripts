.PHONY: check deploy

SCRIPTS_DIR := scripts
SCRIPTS := $(wildcard $(SCRIPTS_DIR)/*)
INSTALL_DIR := /usr/local/bin

check:
	@echo "Running shellcheck on all scripts..."
	@for script in $(SCRIPTS); do \
		echo "Checking $$script..."; \
		shellcheck "$$script"; \
	done

deploy:
	@echo "Making scripts executable..."
	@chmod +x $(SCRIPTS)
	@echo "Copying scripts to $(INSTALL_DIR)..."
	@sudo cp $(SCRIPTS) $(INSTALL_DIR)/
	@echo "Deployment complete!"
