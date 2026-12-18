#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

rustup target add wasm32-unknown-unknown
cargo build --release --target wasm32-unknown-unknown -p folio-designs-web

mkdir -p web/src/wasm
wasm-bindgen \
  target/wasm32-unknown-unknown/release/folio_designs_web.wasm \
  --out-dir web/src/wasm \
  --target web \
  --no-typescript
