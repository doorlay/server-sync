.PHONY: build run publish 

build:
	go build -o ~/bin/server-sync main.go

run: build
	~/bin/server-sync

publish: build
	./bootstrap.sh
