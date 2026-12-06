PLAYBOOK ?= playbook.yml
BECOME ?= --ask-become-pass
ARGS ?=

ANSIBLE_PLAYBOOK = ansible-playbook $(BECOME) $(PLAYBOOK) $(ARGS)

.PHONY: run dry-run syntax

run:
	$(ANSIBLE_PLAYBOOK)

dry-run:
	$(ANSIBLE_PLAYBOOK) --check --diff

syntax:
	ansible-playbook --syntax-check $(PLAYBOOK)
