# Render VLESS 节点（Docker 部署包）

- 镜像：`ghcr.io/xtls/xray-core:latest`，`entrypoint.sh` 在容器启动时按环境变量生成 Xray 配置。
- 协议：VLESS + WebSocket，路径默认 `/vless`，不加密（TLS 由 Render 入口终止，443）。
- 环境变量（在 Render 控制台设置，绝不写进仓库）：
  - `VLESS_UUID`（必填）：客户端 UUID，部署时现生成。
  - `WS_PATH`（可选，默认 `/vless`）。
  - `PORT` 由 Render 自动注入。
- 部署：Render → New Web Service → 连接本仓库 → Environment 选 Docker → 设 `VLESS_UUID` → Deploy。拿到 `*.onrender.com` 域名后导入链接格式：
  `vless://<UUID>@<host>:443?encryption=none&security=tls&type=ws&host=<host>&path=%2Fvless&sni=<host>#Render-VLESS`
- 注意：Render 免费档空闲 15 分钟会休眠，需用外部定时请求保活；每月 750 实例小时，一台常驻约 720 小时，刚好够。
