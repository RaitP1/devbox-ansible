ARGS ?=

ANSIBLE_PLAYBOOK = ANSIBLE_LOG_PATH=run.log ansible-playbook --ask-become-pass playbook.yml $(ARGS)

.PHONY: deps run dry-run

deps:
	ansible-galaxy collection install -r collections/requirements.yml

run:
	@echo "make $@ $(ARGS)" > run.log
	$(ANSIBLE_PLAYBOOK)

dry-run:
	@echo "make $@ $(ARGS)" > run.log
	$(ANSIBLE_PLAYBOOK) --check --diff
