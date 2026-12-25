# 🥣 ARA 4144 · Guide · Pet Nutrition

[![CI](https://github.com/allyxzs/ara4144/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4144/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4144/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4144/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4144/)

## About
A local-first, trilingual pet care agent for **Pet Nutrition** in the **Guide** role. Educational guidance, myths and facts, and FAQs.

- 🥣 Portion plan
- 🥣 Fresh water
- 🥣 Treat budget
- 🥣 Weight note

## Screenshot
![ARA 4144 screenshot](docs/screenshot.png)

## Demo
![ARA 4144 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: pet and guardian data stays in your browser (localStorage), with no accounts and no tracking. Health content is educational and does not replace a veterinarian.

## Development
Crystal is the primary language: the tested core lives in `src/ara4144.cr` with specs in `spec/ara4144_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
