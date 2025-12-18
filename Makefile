# Demo CLI Makefile
# For Relicta video tutorials

BINARY_NAME := demo
VERSION := $(shell git describe --tags --always --dirty 2>/dev/null || echo "dev")
LDFLAGS := -s -w -X main.Version=$(VERSION)

.PHONY: all build test clean release

all: test build

## Build the binary
build:
	@echo "Building $(BINARY_NAME) $(VERSION)..."
	go build -ldflags="$(LDFLAGS)" -o bin/$(BINARY_NAME) ./cmd/demo

## Run tests
test:
	@echo "Running tests..."
	go test -v -race ./...

## Clean build artifacts
clean:
	@echo "Cleaning..."
	rm -rf bin/ dist/

## Build for all platforms (for releases)
release: clean
	@echo "Building release binaries..."
	@mkdir -p dist
	GOOS=darwin GOARCH=arm64 go build -ldflags="$(LDFLAGS)" -o dist/$(BINARY_NAME)_darwin_aarch64 ./cmd/demo
	GOOS=darwin GOARCH=amd64 go build -ldflags="$(LDFLAGS)" -o dist/$(BINARY_NAME)_darwin_x86_64 ./cmd/demo
	GOOS=linux GOARCH=arm64 go build -ldflags="$(LDFLAGS)" -o dist/$(BINARY_NAME)_linux_aarch64 ./cmd/demo
	GOOS=linux GOARCH=amd64 go build -ldflags="$(LDFLAGS)" -o dist/$(BINARY_NAME)_linux_x86_64 ./cmd/demo
	GOOS=windows GOARCH=amd64 go build -ldflags="$(LDFLAGS)" -o dist/$(BINARY_NAME)_windows_x86_64.exe ./cmd/demo
	@echo "Done! Binaries in dist/"

## Show help
help:
	@echo "Available targets:"
	@echo "  make build    - Build the binary"
	@echo "  make test     - Run tests"
	@echo "  make clean    - Clean build artifacts"
	@echo "  make release  - Build for all platforms"
