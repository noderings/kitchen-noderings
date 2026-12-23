# Thin wrapper so the commands are the same in every NodeRings repository.
# The tasks themselves are in the Rakefile.
RAKE ?= bundle exec rake

.PHONY: check lint fmt hooks

check: ## Chefstyle and unit tests, as CI runs them; changes no files
	$(RAKE) check

lint: ## Chefstyle only
	$(RAKE) lint

fmt: ## Auto-correct Chefstyle offenses
	$(RAKE) fmt

hooks: ## Use the tracked git hooks (.githooks/pre-push runs `make lint`)
	git config core.hooksPath .githooks
