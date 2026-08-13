# common.mk — verbos padrão da casa. Os mesmos em qualquer stack.
# Regra de ouro: nenhum target chama binário de ferramenta diretamente;
# tudo passa pelos scripts de scripts/<estágio>/ com a config central.

PIPELINES_DIR ?= .pipelines
SHELL := bash
.DEFAULT_GOAL := help

.PHONY: help setup lint test test-int sast build clean

help: ## lista os targets disponíveis
	@grep -hE '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort -u | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

# Os verbos abaixo são compostos pelos .mk de linguagem via double-colon:
# cada linguagem adiciona sua fatia; o verbo continua um só.
setup::  ## instala dependências de todas as stacks presentes
lint::   ## roda todos os linters com a config central
test::   ## roda os testes unitários (sem Docker)
test-int:: ## roda integração/isolamento (precisa de Docker)
sast::   ## roda os scanners de segurança
build::  ## builda artefatos de produção
clean::  ## remove artefatos e caches
