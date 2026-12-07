FROM golang:1.27-alpine AS builder
RUN apk add --no-cache git
RUN git clone --depth 1 https://github.com/XTLS/Xray-core.git /src \
 && cd /src \
 && go get github.com/pion/dtls/v3@v3.1.14 \
 && go mod tidy \
 && CGO_ENABLED=0 go build -o /usr/local/bin/xray -trimpath -ldflags "-s -w" ./main
FROM alpine:3.24
COPY --from=builder /usr/local/bin/xray /usr/local/bin/xray
COPY config.json.template /usr/local/etc/xray/config.json.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
