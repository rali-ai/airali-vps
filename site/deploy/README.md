# airali.me 部署记录

网站运行在法兰克福 ARM VPS（`138.2.155.159`），复用现有 KPanel 的 Docker Nginx。站点文件放在宿主机 `/home/web/html/airali-vps/`，Nginx 配置放在 `/home/web/conf.d/airali.me.conf`。没有改动原有 `default.conf` 或其他容器。

## 已实施

1. 用 `SITE_URL=https://airali.me`、`BASE_PATH=/` 运行 `npm run build`，生成 `site/dist/`。
2. 将构建产物上传到网站目录；HTTP 配置先验证 `/.well-known/acme-challenge/` 可从外部访问。
3. 在原有 IPv4 防火墙拒绝规则前允许 TCP 80/443，并把同一条规则写入 `/etc/iptables/rules.v4`。原文件备份为 `rules.v4.pre-airali-site`。
4. 用 Certbot 的 Snap 版本和 Webroot 方式为 `airali.me` 签发 Let's Encrypt 证书。Nginx 容器从 `/home/web/certs/` 读取副本；续期钩子 `renew-airali-cert.sh` 负责复制新证书并重载 Nginx。
5. Cloudflare 中 `airali.me` 的 A 记录指向此 VPS，已开启代理，SSL/TLS 模式为“完整（严格）”。

## 更新网站

在本机仓库 `site/` 中构建后，将 `dist/` 上传到 `/home/web/html/airali-vps/`。上传时保留现有 `.well-known` 目录；文件设为 644，目录设为 755。先运行 `docker exec nginx nginx -t`，通过后再运行 `docker exec nginx nginx -s reload`。站点是静态文件，更新页面本身通常不需要重载 Nginx。

## 证书和检查

- 证书原件：`/etc/letsencrypt/live/airali.me/`。
- Nginx 读取的副本：`/home/web/certs/airali.me.fullchain.pem`、`airali.me.privkey.pem`。
- 续期钩子：`/etc/letsencrypt/renewal-hooks/deploy/renew-airali-cert.sh`。
- 检查：首页、`/en/`、`/guide/3-deploy/` 均应返回 200；HTTP 应跳转到 HTTPS。
- Certbot 的续期任务由 Snap 提供。已用 `sudo /snap/bin/certbot certonly --dry-run --webroot -w /home/web/html/airali-vps -d airali.me --non-interactive --agree-tos` 成功模拟续期。`certbot renew --dry-run` 会先随机等待数分钟。

## 回退

将 `/home/web/conf.d/airali.me.conf` 移走并通过 `docker exec nginx nginx -t` 检查后重载 Nginx，即可停止新站而不影响原有默认站点。若需撤销新增的 IPv4 放行规则，先从运行中的 INPUT 链和 `/etc/iptables/rules.v4` 中删除对应的 `80,443` 规则；不要覆盖 Docker 当前的其他规则。

## 环境说明

这台 ARM VPS 的 Ubuntu 软件源中，`resolute-security` 的 URL 原已写成 `https:///ubuntu-ports/`，导致 `apt-get update` 失败。本次没有修改软件源，改用系统已安装的 Snap 来安装 Certbot。可在单独的系统维护任务中修复该软件源。
