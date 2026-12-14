.PHONY: check build vet test deps verify

ifeq ($(OS),Windows_NT)
NULL_DEVICE := NUL
else
NULL_DEVICE := /dev/null
endif

check:
	gofmt -e . > $(NULL_DEVICE)

build:
	go build ./...

vet:
	go vet ./...

test:
	go test ./...

deps:
	go mod tidy -diff

verify: check build vet test deps
