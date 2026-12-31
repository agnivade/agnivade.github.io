HUGO ?= hugo

.PHONY: help run build clean new

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-8s %s\n", $$1, $$2}'

run: ## Serve the site locally with live reload at http://localhost:1313
	$(HUGO) server

build: ## Build the production site into public/
	$(HUGO) --gc --minify

clean: ## Remove generated files
	rm -rf public resources .hugo_build.lock

new: ## Create a new post: make new POST=my-post-slug
	$(HUGO) new "content/posts/$$(date +%F)-$(POST).md"
