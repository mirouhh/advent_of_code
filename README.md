# Advent of Code

[![CircleCI](https://dl.circleci.com/status-badge/img/gh/mirouhh/advent_of_code/tree/main.svg?style=svg)](https://dl.circleci.com/status-badge/redirect/gh/mirouhh/advent_of_code/tree/main)

This repository contains my approaches to solve the puzzles of the [Advent of Code](https://adventofcode.com/), written in Ruby and developed test-first.

## Contents

- `2023/` – `2026/`: one directory per year, one subdirectory per day, e.g. `2025/Day_11_Reactor/`.
- Each day contains (since 2025):
  - `README.md` – the puzzle description
  - `sample_input.txt` – the example from the description
  - `input.txt` – my personal puzzle input
  - `lib/` – the implementation
  - `test/` – Minitest tests
  - `<puzzle>.rb` – script that prints the answers for sample and puzzle input
- `CLAUDE.md` – conventions for commit messages

## Setup

- Ruby (currently 4.0). Minitest ships with Ruby as a bundled gem, so nothing else needs to be installed. If it is missing anyway, install it with `gem install minitest`.

## Usage

Run the tests of a day:

    ruby 2025/Day_11_Reactor/test/graph_test.rb

Compute the answers:

    ruby 2025/Day_11_Reactor/reactor.rb
