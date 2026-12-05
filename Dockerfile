FROM golang:alpine AS builder
WORKDIR /app

# 安装 git 并拉取最新版 derper 编译（-s -w 压缩二进制体积）
RUN apk add --no-cache git
RUN CGO_ENABLED=0 go install -ldflags="-s -w" -v tailscale.com/cmd/derper@main

# 运行镜像：使用极轻量的 Alpine
FROM alpine:latest
WORKDIR /app
RUN apk add --no-cache ca-certificates iptables tzdata

COPY --from=builder /go/bin/derper /app/derper

ENTRYPOINT ["/app/derper"]
