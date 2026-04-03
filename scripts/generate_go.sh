#!/usr/bin/env bash

set -euo pipefail

SCRIPTS_DIR=$(cd "$(dirname "$0")" && pwd)
ZPROTO_ROOT=$(cd "$SCRIPTS_DIR/.." && pwd)
PROTO_DIR="$ZPROTO_ROOT/proto"
INCLUDE_DIR="$ZPROTO_ROOT/include"
MODULE_PATH="github.com/zaibyte/zproto"
ENABLE_GRPC_GATEWAY="${ENABLE_GRPC_GATEWAY:-0}"

export PATH="$(go env GOPATH)/bin:$PATH"

echo "install tools..."
go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.36.10
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@v1.5.1
if [ "$ENABLE_GRPC_GATEWAY" = "1" ]; then
    go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-grpc-gateway@v2.27.2
fi
echo "install tools done"

rm -rf "$ZPROTO_ROOT/pkg"
mkdir -p "$ZPROTO_ROOT/pkg"

echo "generate go code..."
protoc \
  -I"$PROTO_DIR" \
  -I"$INCLUDE_DIR" \
  --go_out="$ZPROTO_ROOT" \
  --go_opt=module="$MODULE_PATH" \
  --go-grpc_out="$ZPROTO_ROOT" \
  --go-grpc_opt=module="$MODULE_PATH",require_unimplemented_servers=false \
  "$PROTO_DIR"/*.proto

if [ "$ENABLE_GRPC_GATEWAY" = "1" ]; then
  protoc \
    -I"$PROTO_DIR" \
    -I"$INCLUDE_DIR" \
    --grpc-gateway_out="$ZPROTO_ROOT" \
    --grpc-gateway_opt=module="$MODULE_PATH",generate_unbound_methods=true \
    "$PROTO_DIR"/keeperpb.proto
fi
