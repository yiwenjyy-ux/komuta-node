FROM alpine:3.24
RUN apk add --no-cache ca-certificates unzip wget \
 && wget -q -O /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip -o -q /tmp/xray.zip -d /usr/local/bin/ xray \
 && chmod +x /usr/local/bin/xray \
 && rm /tmp/xray.zip
COPY config.json.template /usr/local/etc/xray/config.json.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
