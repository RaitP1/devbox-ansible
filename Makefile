PLAYBOOK ?= playbook.yml
BECOME ?= --ask-become-pass
ARGS ?=
LOG ?= run.log

ANSIBLE_PLAYBOOK = ANSIBLE_LOG_PATH=$(LOG) ansible-playbook $(BECOME) $(PLAYBOOK) $(ARGS)

.PHONY: run dry-run syntax

run:
	@echo "make $@ $(ARGS)" > $(LOG)
	$(ANSIBLE_PLAYBOOK)

dry-run:
	@echo "make $@ $(ARGS)" > $(LOG)
	$(ANSIBLE_PLAYBOOK) --check --diff

syntax:
	ansible-playbook --syntax-check $(PLAYBOOK)
