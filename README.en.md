# airali VPS

[中文](./README.md) · **English** · [한국어](./README.ko.md) · [日本語](./README.ja.md) · [العربية](./README.ar.md) · [Español](./README.es.md) · [Français](./README.fr.md) · [Русский](./README.ru.md) · [Deutsch](./README.de.md) · [Português](./README.pt.md)

Travelling to a country where the internet is hard to use? Keep using the websites and AI tools you rely on.

<a href="https://airali.me/en/"><picture><source media="(prefers-color-scheme: dark) and (max-width: 600px)" srcset="docs/readme/button-en-narrow-dark.svg"><source media="(max-width: 600px)" srcset="docs/readme/button-en-narrow-light.svg"><source media="(prefers-color-scheme: dark)" srcset="docs/readme/button-en-dark.svg"><img src="docs/readme/button-en-light.svg" width="100%" alt="Learn step by step: set up, then verify · Start learning · airali.me/en"></picture></a>

Step-by-step tutorial website: <https://airali.me/en/> (Chinese version: <https://airali.me>)

How it works: install Codex on your own computer, buy an overseas server, let Codex set it up remotely with this project, then import a subscription on your phone and computer. **You don't install anything on the server, and you don't log in to it.** The connection is yours alone, not shared with strangers.

## What you get

- **Your own connection** for your computer, phone and router. A main node and a backup node: if one fails, it switches to the other automatically.
- **Works right after import.** Routing rules for common websites and AI tools are already set. Websites in mainland China connect directly; everything else goes through your server.
- **CLIProxyAPI**: your own API endpoint and admin panel, updated to the latest version automatically.
  - ⚠️ **Don't connect a Claude account to CLIProxyAPI**: Anthropic's policy doesn't allow it. OpenAI has said ChatGPT accounts can be used this way — I personally love using it to make images.
- **Secure**: the server only accepts the key on your computer, and uses a proper HTTPS certificate, so browsers never warn "not secure".
- **Almost no upkeep**: certificates, rules and CLIProxyAPI update themselves, and the configuration is backed up every day.

## Four steps

### 1. Install Codex on your computer

Codex is OpenAI's AI app; you sign in with a paid ChatGPT plan. It goes on **your own computer**, not on the server.

- **Beginners**: install the desktop app. On Windows, search for **Codex** in the Microsoft Store and install it; on a Mac, download it from the [Codex website](https://openai.com/codex/). Open it and sign in with your ChatGPT account.
- **Experienced users**: use the [Codex](https://github.com/openai/codex) command line. Already installed? Run `codex` in your terminal and just talk to it.

No ChatGPT plan? Step 3 on the [tutorial website](https://airali.me/en/guide/3-deploy/) has a "Type it yourself" route.

### 2. Buy a server

The system must be **Ubuntu 24.04**: BandwagonHost doesn't let you pick it when ordering, so reinstall it once in KiwiVM after the server is ready ([how](https://airali.me/en/guide/2-buy-server/#switch-the-os-to-ubuntu)), then use the new root password. Once the server is ready, write down three things from the control panel: **server IP, root password (or key file) and SSH port**. On BandwagonHost, also note the **VEID and API key** (on the API page in KiwiVM's left menu — [how to find them](https://airali.me/en/howto/traffic-and-ip/)) so the traffic your apps show matches the dashboard.

After buying, you don't log in to the server or install anything on it — the next step is Codex's job.

### 3. Let Codex set it up

Open Codex from step 1 (any other AI tool that can run commands on your computer works too). Copy the text below, fill it in and send it:

```text
Please set up my new server using the "airali VPS" plan.

Plan: https://github.com/rali-ai/airali-vps
First download this project to my computer and read
skills/airali-vps/SKILL.md in full. Follow its steps and rules
exactly, and use the project's scripts for setup and verification.
Please talk to me in English.

My server:
- IP:
- Login: initial password (let me type it myself; don't ask me to send it in the chat)
- SSH user and port: default
- Name I want to log in with: bwg
- BandwagonHost VEID and API Key (for official traffic usage; delete this line if it isn't BandwagonHost):
```

What to fill in:

- **IP**: the server IP from the control panel.
- **Login**: if your provider gave you a key file, change it to `key file: path to the file` (a zip is fine).
- **Name**: replace `bwg` with any name you like. Afterwards, typing `ssh that-name` logs you into the server.
- **BandwagonHost**: fill in the VEID and API key on the last line. Your apps then read the traffic quota, usage and reset day straight from BandwagonHost, so 1 TB and 2 TB plans both show correctly. **Not on BandwagonHost? Delete that line**; usage is then shown against 1000 GB a month.

If the user and port are not root / 22, replace "default" with the real values.

Then wait for the AI to finish, usually 10–20 minutes. At one point a password box pops up on your computer; type the server password into it once. **Never paste the password into the chat.** When setup is done, password login is turned off and only this computer can log in.

If the AI can't download the project, [download the ZIP](https://github.com/rali-ai/airali-vps/archive/refs/heads/main.zip) yourself, unzip it, and add a line to the text above: "The project is already at: folder path".

When it's done, a new file `my-server-your-name-subscriptions-and-accounts-en.md` appears on your desktop with:

- the **Clash subscription URL** for computer and router, and the **Shadowrocket subscription URL** for iPhone;
- the 3x-ui panel address, username and password;
- the CLIProxyAPI admin address, admin login key, API address and API key.

<details>
<summary>Set up servers often? Install it as a skill and call it in one sentence</summary>

Run once in a terminal:

```bash
git clone https://github.com/rali-ai/airali-vps.git
mkdir -p ~/.claude/skills ~/.codex/skills
cp -R airali-vps/skills/airali-vps ~/.claude/skills/
cp -R airali-vps/skills/airali-vps ~/.codex/skills/
cp -R airali-vps/skills/xiaoxiaodong-computer ~/.claude/skills/
cp -R airali-vps/skills/xiaoxiaodong-computer ~/.codex/skills/
```

After that, tell the AI "use airali-vps to set up my new server" and it will ask for the server details. `xiaoxiaodong-computer` is an upstream computer check for a Los Angeles profile (in testing); use it only if that profile applies to you.

</details>

### 4. Import the subscription

- **Computer (Clash Verge Rev recommended)**: install [Clash Verge Rev](https://github.com/clash-verge-rev/clash-verge-rev/releases), import the Clash subscription URL, choose **Rule** mode and turn on **TUN mode** (Virtual Network Interface; install the service when prompted). With System Proxy alone, the browser's WebRTC can reveal your real IP — see the [WebRTC leak fix guide](./docs/Clash-Verge-WebRTC泄露修复手册.md) (in Chinese, written so an AI assistant can follow it step by step).
- **iPhone**: import the Shadowrocket subscription URL in Shadowrocket.
- **Router (OpenClash)**: the same Clash subscription URL works, so every device at home uses the line. Add it under Config Subscribe (don't upload the YAML file, or the usage bar won't show and rules won't auto-update), turn off online subscription conversion, and use the Meta core.
- **Already using v2rayN (Windows / Mac / Linux)**: it works, but only as a fallback. Import the subscription URL from the "Shadowrocket (iPhone)" row (not the Clash row), pick the "bypass mainland China" routing, and turn on TUN against WebRTC leaks. That subscription has only the nodes — none of the AI routing or WeChat-direct rules — so Clash Verge Rev remains the recommended desktop app. See the [v2rayN guide](https://airali.me/en/howto/v2rayn/).

For a Los Angeles route, you can open the upstream [XXD Network Check](https://check.xiaoxiaodong.ai/?lang=en). Its 100-point score targets a local user in Los Angeles. For every region, first check DNS, WebRTC and the actual exit IP (check WebRTC on a computer).

> This external checker belongs to the upstream author. Its 100-point target assumes a Los Angeles DMIT/BandwagonHost profile. For other locations or providers, check DNS, WebRTC and your actual exit IP; do not change your time zone just to chase the score.

<p align="center"><a href="https://check.xiaoxiaodong.ai/?lang=en"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/readme/check-en-dark.svg"><img src="docs/readme/check-en-light.svg" width="480" alt="Optional Los Angeles network check · upstream external site"></picture></a></p>

**Los Angeles profile only: want to try the upstream computer check? (In testing)** If you have Codex, send it the text below. It should list proposed changes and wait for your approval. Changes may affect your time zone, browser language and system IPv6. Install Clash Verge and import your subscription first.

```text
I use a Los Angeles DMIT/BandwagonHost route. Please use the upstream xiaoxiaodong-computer test plan to check this computer. Explain the impact of each proposed change and wait for my approval before making it.

Plan: https://github.com/rali-ai/airali-vps
First download this project to my computer and read skills/xiaoxiaodong-computer/SKILL.md in full.
Follow its steps and rules exactly, and use the project's scripts to check and make changes.
Before changing any setting, show me the list of changes first and wait for me to agree.
If you can't run commands on my computer, tell me right away instead of making me type commands one by one.
Please talk to me in English.
```

## Before you travel

- **Set everything up and test it before you leave.** Once you're on a restricted network, downloading the project or even opening AI tools may get much harder.
- Install the clients and import the subscriptions on both phone and computer, and check that both nodes connect.
- The same server can feel faster or slower depending on where you are and which carrier you use. That's normal. If it won't connect somewhere, try another network first (hotel Wi-Fi, mobile data, another carrier). If none work, the IP is probably blocked there; your provider can give you a new one.
- Keep the connection to yourself and your family. Don't share it.

## Checking your server later

Send this to the AI (replace `bwg` with your name):

```text
Please check my server using the "airali VPS" plan: ssh bwg

Plan: https://github.com/rali-ai/airali-vps
Download the project and read the "以后的复核和维护" (later checks and
maintenance) part of skills/airali-vps/SKILL.md.
Only check first, tell me what failed and why, and fix things only after I agree.
Don't show passwords, subscription URLs or keys in the chat.
Please talk to me in English.
```

Detailed docs ([troubleshooting](./skills/airali-vps/references/troubleshooting.md), [design notes](./skills/airali-vps/references/design.md)) are currently in Chinese; your AI can read them for you.

## Feedback and suggestions

For updates and feedback, visit the [airali-vps repository](https://github.com/rali-ai/airali-vps).


## Privacy

- This project contains no information about any real server.
- Every server's passwords, keys, subscription URLs and API keys are freshly generated during setup and stored only on the server and your own computer. The AI doesn't show them in the chat.
- Don't post your login file, subscription URLs or keys anywhere, and don't screenshot them.
- To report a security issue, see [SECURITY.md](./SECURITY.md).

## License

[MIT](./LICENSE)
