.PHONY: check build vet test installdeps deps verify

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

installdeps:
	go mod download

deps:
	go mod tidy -diff

verify: check build vet test deps
