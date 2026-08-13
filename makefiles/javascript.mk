# javascript.mk — fatia Node/TS dos verbos padrão. Inclua depois de common.mk.
# O projeto define JS_DIR (default: raiz). Nunca chame as ferramentas direto.

JS_DIR ?= .

.PHONY: js-setup js-lint js-test js-sast js-build

setup:: js-setup
lint:: js-lint
test:: js-test
sast:: js-sast
build:: js-build

js-setup:
	cd $(JS_DIR) && npm ci

js-lint:
	bash $(PIPELINES_DIR)/scripts/10-code-check/node-lint.sh $(JS_DIR)

js-test:
	bash $(PIPELINES_DIR)/scripts/30-tests/node-test.sh $(JS_DIR)

js-sast:
	bash $(PIPELINES_DIR)/scripts/20-security/gitleaks.sh
	bash $(PIPELINES_DIR)/scripts/20-security/npm-audit.sh $(JS_DIR)

js-build:
	cd $(JS_DIR) && npm run build
