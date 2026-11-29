#!/usr/bin/env bash
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"

if command -v JSBSim >/dev/null 2>&1; then
    SIM="$(command -v JSBSim)"
elif command -v jsbsim >/dev/null 2>&1; then
    SIM="$(command -v jsbsim)"
else
    echo "JSBSim executable not found."
    exit 1
fi

echo "Starting BalloonGlider6lb..."
exec "$SIM" --root="$ROOT" --script="$ROOT/scripts/balloon-glider-pop.xml"
