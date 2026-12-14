#!/bin/sh
# Build and time software and 8087 benchmarks; see perfrun.py for details.
# usage: ./perfrun.sh [-j jobs] [-t seconds] [-b benches] [-k] [--ntvdm path] [name-filter ...]
exec python3 "$(dirname "$0")/perfrun.py" "$@"
