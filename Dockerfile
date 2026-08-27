# ---- builder: 下载并解压 AriaNg ----
FROM alpine:3.24 AS builder

ARG NG_VERSION=1.3.14

WORKDIR /aria2ng
RUN apk add --no-cache unzip ca-certificates && \
    wget -O /tmp/AriaNg.zip \
        "https://github.com/mayswind/AriaNg/releases/download/${NG_VERSION}/AriaNg-${NG_VERSION}.zip" && \
    unzip -d /aria2ng /tmp/AriaNg.zip && \
    rm /tmp/AriaNg.zip

# ---- runtime: 最小化镜像，仅含 darkhttpd + 静态文件 ----
FROM alpine:3.24

ARG NG_VERSION=1.3.14
ENV NG_VERSION=${NG_VERSION}

# 非 root 用户运行，darkhttpd 绑定 8080 (>1024) 无需特权
RUN addgroup -S app && adduser -S -G app app && \
    apk add --no-cache darkhttpd

COPY --from=builder --chown=app:app /aria2ng /aria2ng
COPY --chown=app:app --chmod=0755 start.sh /aria2ng/start.sh

WORKDIR /aria2ng
USER app

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:8080/ || exit 1

CMD ["./start.sh"]
