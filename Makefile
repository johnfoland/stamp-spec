.PHONY: check lint links

# Everything CI runs.
check: lint links

lint:
	npx markdownlint-cli2 "**/*.md"

links:
	git ls-files --cached --others --exclude-standard '*.md' ':!CHANGELOG.md' | xargs -n1 npx markdown-link-check -q -c .markdown-link-check.json
