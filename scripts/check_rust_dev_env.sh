#!/usr/bin/env bash
set -euo pipefail

echo "== OpenTelemetry Rust – development environment check =="

required_tools=(
  "rustc"
  "cargo"
  "rustfmt"
)

optional_tools=(
  "cargo-deny"
  "cargo-nextest"
)

missing_required=0

echo
echo "Checking required tools:"
for tool in "${required_tools[@]}"; do
  if command -v "${tool}" >/dev/null 2>&1; then
    version="$(${tool} --version 2>/dev/null || echo "version: unknown")"
    echo "  [OK] ${tool} (${version})"
  else
    echo "  [MISSING] ${tool} is not installed or not on PATH."
    missing_required=1
  fi
done

echo
echo "Checking optional tools (nice to have, not required):"
for tool in "${optional_tools[@]}"; do
  if command -v "${tool}" >/dev/null 2>&1; then
    version="$(${tool} --version 2>/dev/null || echo "version: unknown")"
    echo "  [OK] ${tool} (${version})"
  else
    echo "  [INFO] ${tool} not found. Install it if you want to use related workflows."
  fi
done

if [ "${missing_required}" -ne 0 ]; then
  echo
  echo "One or more required tools are missing."
  echo "Please install them and re-run this script before running tests."
  exit 1
fi

echo
echo "Environment check completed successfully – required Rust tooling is available."
