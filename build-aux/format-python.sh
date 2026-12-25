#!/usr/bin/env bash

paths=(showtime)

# Uses pyproject.toml.
ruff check --fix --select I "${ruff_args[@]}" "${paths[@]}"
ruff format "${ruff_args[@]}" "${paths[@]}"
