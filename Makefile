.PHONY: build run test clean deps

build:
	go build -o bin/server ./cmd/server

run:
	go run ./cmd/server

test:
	go test -v ./...

clean:
	rm -rf bin/

deps:
	go mod download
	go mod tidy

lint:
	golangci-lint run

docker-build:
	docker build -t go-app .

docker-run:
	docker run -p 8080:8080 --env-file .env go-app