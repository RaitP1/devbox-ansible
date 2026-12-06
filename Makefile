PLAYBOOK ?= playbook.yml
BECOME ?= --ask-become-pass
ARGS ?=

ANSIBLE_PLAYBOOK = ansible-playbook $(BECOME) $(PLAYBOOK) $(ARGS)

.PHONY: run dry-run syntax help

help: ## Show available targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-8s %s\n", $$1, $$2}'

run: ## Apply the playbook
	$(ANSIBLE_PLAYBOOK)

dry-run: ## Show what would change without applying
	$(ANSIBLE_PLAYBOOK) --check --diff

syntax: ## Validate playbook syntax
	ansible-playbook --syntax-check $(PLAYBOOK)
