# pipelines

> **TL;DR:** CI compartilhado da EFSX em estágios numerados — `10-code-check`, `20-security`, `30-tests`, `40-delivery` — exposto de três formas: **makefiles incluíveis** (`common.mk`, `golang.mk`, `javascript.mk`), **scripts por estágio** (a única forma sancionada de invocar ferramenta) e **workflows reutilizáveis** do GitHub Actions. Um repo novo ganha lint + testes + scanners + delivery pelo custo de um YAML de linhas `uses:`.

## A regra de ouro

**Never call tool binaries directly.** Sempre `make lint`, `make test`, `make sast`, `make build` — os targets invocam os scripts deste repo, que carregam a config central correta. **Local e CI rodam exatamente os mesmos scripts**; se passa na sua máquina, passa no CI, e vice-versa.

## Como um repo consome

1. `Makefile` do projeto:

```make
PIPELINES_REF ?= main
PIPELINES_DIR ?= .pipelines

$(PIPELINES_DIR):
	git clone --depth 1 --branch $(PIPELINES_REF) https://github.com/EFSX/pipelines.git $(PIPELINES_DIR)

pipelines-update: ## re-sincroniza os makefiles/scripts compartilhados
	rm -rf $(PIPELINES_DIR) && $(MAKE) $(PIPELINES_DIR)

-include $(PIPELINES_DIR)/makefiles/common.mk
-include $(PIPELINES_DIR)/makefiles/golang.mk      # se houver Go
-include $(PIPELINES_DIR)/makefiles/javascript.mk  # se houver Node
```

2. Variáveis que o projeto define antes dos includes (todas têm default):

| Variável | Default | Significado |
|---|---|---|
| `GO_DIR` | `.` | diretório do módulo Go (`backend` num monorepo) |
| `JS_DIR` | `.` | diretório do projeto Node (`app` num monorepo) |
| `GO_BUILD_PKG` | `./...` | pacote(s) de build |
| `INT_TEST_TAG` | `integration` | build tag da fase de integração |

3. CI do projeto: `uses: EFSX/pipelines/.github/workflows/golang-ci.yml@<SHA>` (e/ou `node-ci.yml`), **pinado em SHA de commit** — tag mutável pode ser reapontada.

4. `.gitignore` do projeto: adicione `.pipelines/`.

## Estágios

| Estágio | Conteúdo | Verbo |
|---|---|---|
| `10-code-check` | golangci-lint (config central `configs/golangci.yml`) · eslint (base central) · knip | `make lint` |
| `20-security` | gitleaks (histórico completo) · govulncheck · npm audit | `make sast` |
| `30-tests` | unit (sem Docker) · integração/isolamento (Postgres real, por build tag) | `make test` / `make test-int` |
| `40-delivery` | imagem Docker → GHCR (a MESMA imagem que produção roda) | workflow `docker-delivery.yml` |

## Regras que este repo impõe

- Config de ferramenta mora AQUI (`configs/`); o projeto só guarda **supressões de falso-positivo** justificadas (`.gitleaksignore`, etc.).
- **Testes nunca dependem dos jobs de security** — "tests are the primary signal": scanner quebrado não pode pular a suíte silenciosamente.
- Scripts degradam honestamente: ferramenta ausente **falha alto** com instrução de instalação (nunca `exit 0` silencioso).
- Todo desvio de um projeto em relação ao pipeline compartilhado é documentado no cabeçalho do workflow do projeto **com a condição de reconvergência**.

## License

Proprietário — todos os direitos reservados.
