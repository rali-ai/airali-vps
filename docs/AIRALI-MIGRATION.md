# airali-vps 改名与网站部署记录

## 已完成的本地工作

- 仓库内项目名称、Skill 目录、部署脚本名称、服务标识及主要文档链接统一为 `airali-vps`。
- 教程网站的站名和 GitHub 链接改为 `airali-vps`；移除原作者的个人社交入口和邀请链接。
- 保留原项目及第三方 `xxd-ui-kit` 的 MIT 版权声明；第三方组件的 CSS 类名和文件名保持其接口名称。
- 网站本地构建成功，生成 145 个静态页面；Python 和 Shell 脚本已做语法检查。

## 网站上线进度

1. 已确认法兰克福 ARM VPS 和正式域名 `airali.me`。
2. 已将静态站点部署到现有 Docker Nginx，开放 IPv4 80/443，签发 Let's Encrypt 证书。
3. 已在 Cloudflare 添加代理 A 记录，SSL/TLS 设为“完整（严格）”。
4. 已通过浏览器访问中文和英文首页；外部 HTTPS 首页及教程页均返回 200。
5. Certbot 的证书续期模拟已通过，自动续期计时器在运行。
6. 改名代码已推送到 `rali-ai/airali-vps` 的 `main` 分支；仓库主页已更新为 `https://airali.me`。

## 当前环境注意事项

- 法兰克福 ARM VPS 上已有 Docker Nginx、KPanel 及其他容器；新站以独立域名共享现有入口，原配置未覆盖。详细路径与回退方式见 `site/deploy/README.md`。
- 网站部署在法兰克福 ARM VPS；法兰克福 AMD VPS 不承担本站服务。
- GitHub Pages 尚未启用，`rali-ai.github.io/airali-vps` 只是备用站点的计划地址，尚未验证可访问。
- API 配置、SSH 私钥和服务器敏感信息不纳入仓库。
