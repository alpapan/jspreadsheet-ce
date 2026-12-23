#!/usr/bin/env bash
# Lint this repository with ESLint under eslint.config.mjs. `pixi run lint [paths...]` runs it.
# With no path it checks the whole repository; paths, relative to the repository, replace that.
#
# LINT_CHECK_ONLY=1 makes it read-only; without it ESLint fixes what it can.
#
# Exit status: 0 clean; 1 a finding; 2 ESLint could not run over the configuration or a path;
# 69 the dependencies are not installed.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 69
if [ ! -x node_modules/.bin/eslint ]; then
    echo "lint: node_modules/.bin/eslint is missing; run: pixi run install" >&2
    exit 69
fi

# The options go in front of the paths in "$@", never in an array of their own: the bash macOS
# ships, 3.2, fails under `set -u` on expanding an empty array.
[ "$#" -gt 0 ] || set -- .
[ "${LINT_CHECK_ONLY:-}" = 1 ] || set -- --fix "$@"
exec node_modules/.bin/eslint "$@"
