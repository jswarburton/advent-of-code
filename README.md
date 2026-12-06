# Advent of Code

![](https://github.com/jswarburton/advent-of-code/actions/workflows/python.yml/badge.svg)
[![Python 3.13](https://img.shields.io/badge/python-3.13-blue.svg)](https://www.python.org/downloads/release/python-3130/)

Python solutions for [Advent of Code](https://adventofcode.com) 🎄🎅

For descriptions of the puzzles see the website.

## Setting up local dev environment

    pyenv virtualenv 3.13 aoc
    pyenv activate aoc
    pip install --group test  # needs pip 25.1+

## Running tests and checking formatting

Tests, formatting and lint checks can be run locally in the activated `pyenv` environment:

    tox

To reformat and apply lint fixes run:

    tox -e format

## Setting up a new day

Save your Advent of Code session cookie to `.session`, then run:

    ./setup_day.sh [DAY_NUMBER [YEAR]]

In December, `DAY_NUMBER` and `YEAR` default to today's puzzle (by US Eastern time, when puzzles unlock), so `./setup_day.sh` on its own sets up today. Outside December both are required. This creates the solution and test files from `template/` and downloads your puzzle input.
