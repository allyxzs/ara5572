# ⛵ ARA 5572 · Cronista · Navegação Fluvial

[![CI](https://github.com/allyxzs/ara5572/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5572/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5572/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5572/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5572/)

## Sobre
Agent local-first e trilíngue para **Navegação Fluvial** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- ⛵ Metas de navegação fluvial
- ⛵ Kit de navegação fluvial
- ⛵ Calendário de navegação fluvial
- ⛵ Favoritos de navegação fluvial

## Print
![ARA 5572 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5572 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5572.cr` with specs in `spec/ara5572_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
