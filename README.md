# 🏠 ARA 5615 · Planner · Home Safety

[![CI](https://github.com/allyxzs/ara5615/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5615/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5615/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5615/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5615/)

## About
A local-first, trilingual safety agent for **Home Safety** in the **Planner** role. Plan tasks, deadlines, budget and countdown.

- 🏠 Home Safety map
- 🏠 Home Safety diary
- 🏠 Home Safety questions
- 🏠 Home Safety next steps

## Screenshot
![ARA 5615 screenshot](docs/screenshot.png)

## Demo
![ARA 5615 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. General educational guidance only: it does not replace emergency services or official authorities. In an emergency, call your local emergency number.

## Development
Crystal is the primary language: the tested core lives in `src/ara5615.cr` with specs in `spec/ara5615_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
