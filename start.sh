#!/bin/sh
# --no-server-id: 不在响应头暴露 darkhttpd 版本
exec darkhttpd /aria2ng --port 8080 --no-server-id
