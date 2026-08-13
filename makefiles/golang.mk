# golang.mk — fatia Go dos verbos padrão. Inclua depois de common.mk.
# O projeto define GO_DIR (default: raiz). Nunca chame as ferramentas direto.

GO_DIR ?= .
GO_BUILD_PKG ?= ./...
INT_TEST_TAG ?= integration

.PHONY: go-setup go-lint go-test go-test-int go-sast go-build

setup:: go-setup
lint:: go-lint
test:: go-test
test-int:: go-test-int
sast:: go-sast
build:: go-build

go-setup:
	cd $(GO_DIR) && go mod download

go-lint:
	bash $(PIPELINES_DIR)/scripts/10-code-check/golang-lint.sh $(GO_DIR)

go-test:
	bash $(PIPELINES_DIR)/scripts/30-tests/golang-test.sh $(GO_DIR)

go-test-int:
	bash $(PIPELINES_DIR)/scripts/30-tests/golang-test.sh $(GO_DIR) $(INT_TEST_TAG)

go-sast:
	bash $(PIPELINES_DIR)/scripts/20-security/gitleaks.sh
	bash $(PIPELINES_DIR)/scripts/20-security/govulncheck.sh $(GO_DIR)

go-build:
	cd $(GO_DIR) && CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" $(GO_BUILD_PKG)
