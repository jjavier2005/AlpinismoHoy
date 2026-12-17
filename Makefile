.PHONY: check build test install

ifeq ($(OS),Windows_NT)
NULL_DEVICE := NUL
else
NULL_DEVICE := /dev/null
endif

check:
	gofmt -e . > $(NULL_DEVICE)

build:
	go build ./...

test:
	go test ./...
	
install:
	go mod download