check:
    gofmt -e . > /dev/null

build:
    go build ./...

vet:
    go vet ./...

test:
    go test ./...

deps:
    go mod tidy -diff

verify: check build vet test deps