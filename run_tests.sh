#!/usr/bin/env bash
# Usage: ./run_tests.sh [extra robot options]   e.g. ./run_tests.sh --variable HEADLESS:True
cd "$(dirname "$0")"
python scripts/generate_docs.py
robot --outputdir results "$@" tests
