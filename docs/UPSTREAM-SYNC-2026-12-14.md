# 上游同步记录（2026-12-14）

## 版本与范围

- 同步前本仓库 `main`：`13f58e2`。
- 上游仓库：`nevertoday/xiaoxiaodong-vps`，本次取其 `main` 的 `e870089`；共同基点 `92c5f2c`。
- 上游新增 22 个提交，本仓库在基点之后有 8 个定制提交。本次以合并方式保留双方历史，不强制覆盖本仓库。
- 本次只更新 Git 仓库；未部署 `airali.me`，未登录或修改任何 VPS。

## 上游更新内容

1. 网站阅读间距、页面切换、主题与导航动画调整，保留减少动态效果时的无动画模式。
2. 十种语言的 README 增加网络检测入口图；站内第 5 步、客户端、出差清单及故障说明改用上游作者的外部网络检测站。
3. 增加实验性的 `xiaoxiaodong-computer` Skill，用于检查洛杉矶场景的电脑网络设置；它可能修改时区、IPv6、浏览器语言与定位。
4. 增加 Google 账号安全设置示意动画，调整 Apple、Google Play 付款相关说明，并更新部分常见问题。
5. 更新 IPv6、DNS、WebRTC 与 ChatGPT／Claude 可达性的指导内容。

## 本仓库适配

- 保留 `airali-vps`、`airali.me`、本仓库 Skill、原有部署脚本与链接；清理带入的上游教程旧域名。
- README、站内第 5 步、安装 Skill 页和主 Skill 明确标注：上游的 100 分目标只针对主动选择洛杉矶 DMIT／搬瓦工方案的用户。其他地区以出口 IP、DNS、WebRTC 和实际服务可用性为准，无需为分数修改电脑时区。
- 新的电脑设置 Skill 标为可选、实验性；执行电脑设置变更前需说明影响并取得用户明确选择。此次合并没有运行该 Skill。
- 检测站 `check.xiaoxiaodong.ai` 属于上游作者，是外部网站，不属于 `airali.me`。

## 验证

- `npm run build` 通过：生成 145 个静态页面，中英文搜索索引各 295 个小节。
- 两个 Python 服务端文件通过 `py_compile`；新增 JavaScript 和 README 按钮生成脚本通过 `node --check`。
- 两个本地 Shell 脚本和新增 Mac 脚本通过 `bash -n`；新增 Windows 脚本通过 PowerShell 解析器检查。
- 新增的 20 个网络检测 SVG 按钮通过 XML 解析；Git 差异检查未发现冲突标记或空白错误。
- 上述检查不代表线上站点已经发布，也不代表真实客户端或 VPS 已验收。
