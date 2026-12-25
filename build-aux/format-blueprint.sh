#!/usr/bin/env bash

srcdir="showtime"
find "$srcdir" -name '*.blp' -exec blueprint-compiler format --fix  "$@" {} +
