.PHONY: install build-wasm build dev preview clean

install:
	bun install
	cargo install wasm-bindgen-cli --version 0.2.130

build-wasm:
	./build-wasm.sh

build: build-wasm
	bun run build

dev: build-wasm
	bun run dev

preview:
	bun run preview

clean:
	rm -rf dist src/wasm
