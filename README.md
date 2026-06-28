# aria2ng

AriaNg Web 前端 Docker 镜像，使用 [darkhttpd](https://unix4lyfe.org/darkhttpd/) 作为静态文件服务器。

## 使用

```bash
docker run -d \
  --name aria2ng \
  -p 8080:8080 \
  --restart unless-stopped \
  iuboy/aria2ng:latest
```

打开浏览器访问 `http://localhost:8080`，在 AriaNg 设置中配置你的 aria2 RPC 地址。

镜像同步发布到 GHCR：

```bash
docker run -d -p 8080:8080 ghcr.io/iuboy/aria2ng:latest
```

## 环境与版本

- 基础镜像：`alpine`
- Web 服务器：`darkhttpd`
- AriaNg 版本：见镜像 tag，默认 `1.3.14`

可通过 build-arg 自定义 AriaNg 版本：

```bash
docker build --build-arg NG_VERSION=1.3.14 -t aria2ng .
```

## 端口

| 端口 | 说明 |
| ---- | ---- |
| 8080 | darkhttpd HTTP 服务 |
