### Makefile for zproto

CURDIR := $(shell pwd)

export PATH := $(CURDIR)/bin/:$(PATH)

all: go

init:
	mkdir -p $(CURDIR)/bin

go:
	# Standalone GOPATH
	$(CURDIR)/scripts/generate_go.sh
	go mod tidy
	go build ./pkg/...

.PHONY: all