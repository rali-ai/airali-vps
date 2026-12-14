# airali VPS

[中文](./README.md) · [English](./README.en.md) · [한국어](./README.ko.md) · **日本語** · [العربية](./README.ar.md) · [Español](./README.es.md) · [Français](./README.fr.md) · [Русский](./README.ru.md) · [Deutsch](./README.de.md) · [Português](./README.pt.md)

ネットが使いにくい国へ出張しても、いつものウェブサイトや AI ツールをそのまま使えます。

<a href="https://airali.me/en/"><picture><source media="(prefers-color-scheme: dark) and (max-width: 600px)" srcset="docs/readme/button-ja-narrow-dark.svg"><source media="(max-width: 600px)" srcset="docs/readme/button-ja-narrow-light.svg"><source media="(prefers-color-scheme: dark)" srcset="docs/readme/button-ja-dark.svg"><img src="docs/readme/button-ja-light.svg" width="100%" alt="手順どおりに学ぶ：設定して、必ず検証 · 学習を始める · airali.me/en"></picture></a>

手順を追ったチュートリアルサイト（英語・中国語）：<https://airali.me/en/>（中国語版：<https://airali.me>）

やり方はシンプルです。自分のパソコンに Codex を入れ、海外サーバーを 1 台買い、このプロジェクトどおりに Codex にリモートで設定してもらい、スマホとパソコンに購読を読み込むだけ。**サーバーには何もインストールせず、ログインする必要もありません。** 回線は自分専用で、知らない人とは共有しません。

## 設定が終わると

- **自分だけの回線**：パソコン、スマホ、ルーターで使えます。メインと予備の 2 つのノードがあり、片方がつながらないと自動で切り替わります。
- **読み込めばすぐ使える**：よく使うサイトと AI ツールの振り分けルールは設定済み。中国本土のサイトは直接つながり、それ以外は自分のサーバーを経由します。
- **CLIProxyAPI**：自分専用の API と管理画面。最新版へ自動で更新されます。
  - ⚠️ **Claude のアカウントを CLIProxyAPI につながないでください**：Anthropic のポリシーで認められていません。ChatGPT などは OpenAI が公式に問題ないとしていて、私は画像作りによく使っています。
- **安全**：サーバーにはこのパソコンの鍵でしかログインできません。正式な HTTPS 証明書を使うので「保護されていない通信」の警告も出ません。
- **ほぼ手間なし**：証明書、ルール、CLIProxyAPI は自動で更新され、設定は毎日自動でバックアップされます。

## 4 ステップで使い始める

### 1. パソコンに Codex を入れる

Codex は OpenAI の AI アプリで、有料の ChatGPT プランでログインします。入れるのはサーバーではなく**自分のパソコン**です。

- **初心者の方**：デスクトップアプリを入れます。Windows は Microsoft Store で **Codex** を検索してインストール、Mac は [Codex の公式サイト](https://openai.com/codex/)からダウンロードします。開いたら ChatGPT アカウントでログインしてください。
- **慣れている方**：[Codex](https://github.com/openai/codex) のコマンドライン版を使います。インストール済みなら、ターミナルで `codex` を実行してそのまま話しかけるだけです。

ChatGPT のプランがない場合は、[チュートリアルサイト](https://airali.me/en/guide/3-deploy/)（英語）のステップ 3 にある「Type it yourself」（自分で入力する）方法を使ってください。

### 2. サーバーを買う

OS は **Ubuntu 24.04** が必要です。BandwagonHost は注文時に選べないので、開通後に KiwiVM で一度再インストールしてください（[手順](https://airali.me/en/guide/2-buy-server/#switch-the-os-to-ubuntu)）。再インストール後は新しい root パスワードを使います。開通したら管理画面で 3 つをメモします：**サーバー IP、root パスワード（または鍵ファイル）、SSH ポート**。BandwagonHost の場合は **VEID と API Key** もメモしておきます（KiwiVM 左メニューの「API」ページ、[探し方](https://airali.me/en/howto/traffic-and-ip/)）。クライアントに表示される転送量が管理画面と一致するようになります。

購入後は、サーバーにログインしたり何かをインストールしたりする必要はありません。次のステップは Codex の仕事です。

### 3. Codex に設定してもらう

ステップ 1 の Codex を開きます（パソコンでコマンドを実行できるほかの AI ツールでも構いません）。下の文章をコピーし、埋めてから送ってください。

```text
「airali VPS」方式で、新しく買ったサーバーを設定してください。

方式：https://github.com/rali-ai/airali-vps
まずこのプロジェクトを私のパソコンにダウンロードし、
skills/airali-vps/SKILL.md を最後まで読んでください。
その手順とルールに厳密に従い、プロジェクトのスクリプトで設定と検証を行ってください。
やり取りは日本語でお願いします。

私のサーバー：
- IP：
- ログイン方法：初期パスワード（私が自分で入力します。チャットで送るよう求めないでください）
- SSH ユーザーとポート：デフォルト
- 今後ログインに使う名前：bwg
- BandwagonHost の VEID と API Key（公式の転送量表示用。BandwagonHost でなければこの行を削除）：
```

埋めるところ：

- **IP**：管理画面に表示されているサーバー IP。
- **ログイン方法**：業者から鍵ファイルをもらった場合は `鍵ファイル：ファイルのパス` に変えてください（zip でも可）。
- **名前**：`bwg` を好きな名前に。以後は `ssh その名前` と打つだけでサーバーに入れます。
- **BandwagonHost**：最後の行に VEID と API Key を記入してください。クライアントの転送量の上限・使用量・リセット日が BandwagonHost の管理画面から直接読み込まれ、1TB でも 2TB でも一致します。**BandwagonHost でなければ、その行を削除してください。** その場合は毎月 1000GB として表示されます。

ユーザーとポートが root / 22 でない場合は、「デフォルト」を実際の値に変えてください。

あとは AI が終わるのを待つだけで、通常 10〜20 分です。途中で一度、パソコンにパスワード入力欄が表示されるので、サーバーのパスワードを入力してください。**パスワードはチャットに貼らないでください。** 設定が終わるとパスワードでのログインは無効になり、このパソコンからしかログインできなくなります。

AI がプロジェクトをダウンロードできない場合は、自分で [ZIP をダウンロード](https://github.com/rali-ai/airali-vps/archive/refs/heads/main.zip)して解凍し、上の文章に「プロジェクトはここにあります：フォルダのパス」と一行足してください。

完了すると、デスクトップに `my-server-名前-subscriptions-and-accounts-ja.md` というファイルができます。中身は：

- パソコン・ルーター用の **Clash 購読 URL**、iPhone 用の **Shadowrocket 購読 URL**
- 3x-ui パネルの URL、ユーザー名、パスワード
- CLIProxyAPI 管理画面の URL、管理用ログインキー、API の URL と API キー

<details>
<summary>よくサーバーを設定する方へ：skill としてインストールすれば一言で呼び出せます</summary>

ターミナルで一度だけ実行します。

```bash
git clone https://github.com/rali-ai/airali-vps.git
mkdir -p ~/.claude/skills ~/.codex/skills
cp -R airali-vps/skills/airali-vps ~/.claude/skills/
cp -R airali-vps/skills/airali-vps ~/.codex/skills/
cp -R airali-vps/skills/xiaoxiaodong-computer ~/.claude/skills/
cp -R airali-vps/skills/xiaoxiaodong-computer ~/.codex/skills/
```

以後は AI に「airali-vps で新しいサーバーを設定して」と言うだけで、必要な情報を AI が聞いてきます。パソコンを XXD ネットワークチェックで 100 点にしたいときは、「xiaoxiaodong-computer でパソコンを 100 点に調整して」と言ってください（テスト中）。

</details>

### 4. 購読を読み込む

- **パソコン（おすすめは Clash Verge Rev）**：[Clash Verge Rev](https://github.com/clash-verge-rev/clash-verge-rev/releases) をインストールして Clash 購読 URL を読み込み、**ルール**モードを選び、**TUN モード**（仮想ネットワークアダプター。求められたらサービスをインストール）をオンにします。システムプロキシだけだと、ブラウザの WebRTC から実際の IP が漏れることがあります。[WebRTC 漏洩の修正ガイド](./docs/Clash-Verge-WebRTC泄露修复手册.md)（中国語。AI アシスタントがそのまま手順どおりに進められるように書かれています）を参照してください。
- **iPhone**：Shadowrocket で Shadowrocket 購読 URL を読み込みます。
- **ルーター（OpenClash）**：同じ Clash 購読 URL がそのまま使え、家中の端末がこの回線を通ります。「設定の購読」に URL を追加してください（YAML ファイルをアップロードすると、通信量が表示されずルールも自動更新されません）。「オンライン購読変換」はオフ、コアは Meta を選びます。
- **すでに v2rayN を使っている場合（Windows / Mac / Linux）**：使えますが、あくまで代替です。「Shadowrocket（iPhone）」の行の購読 URL を読み込み（Clash の行ではありません）、ルーティングは「中国本土をバイパス」を選び、WebRTC 漏洩対策に TUN をオンにします。この購読はノードだけで、AI の振り分けや WeChat 直結のルールは入っていないため、パソコンでは引き続き Clash Verge Rev をおすすめします。詳しくは [v2rayN ガイド](https://airali.me/en/howto/v2rayn/)（英語）。

最後に XXD ネットワークチェック <https://check.xiaoxiaodong.ai/?lang=ja> を開きます。十数秒で、自分のネットワークがロサンゼルスの現地ユーザーにどれだけ近いかを 100 点満点で判定してくれます。最も大事なのは漏洩がないことで、「DNS の漏洩がなく、IP を取得できる」「WebRTC の漏洩がなく、IP を取得できる」のどちらも加点されていることを確認してください（WebRTC はパソコンで確認）。

> この外部チェックサイトは上流作者のサービスです。100 点の基準はロサンゼルスの DMIT／BandwagonHost 向けです。他の地域では DNS・WebRTC・実際の出口 IP を確認し、点数のためだけにタイムゾーンを変更しないでください。

<p align="center"><a href="https://check.xiaoxiaodong.ai/?lang=ja"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/readme/check-ja-dark.svg"><img src="docs/readme/check-ja-light.svg" width="480" alt="Optional Los Angeles network check · upstream external site"></picture></a></p>

**100 点に届かず、自分で設定を変えたくないですか？（テスト中）** パソコンに Codex を入れている場合は、下の文章を送ってください。まずチェックを行い、変更する箇所を一覧にしてくれます。あなたが同意してから作業を始めます。タイムゾーン、ブラウザの第一言語、システムの IPv6 は Codex が変更します。Clash Verge のスイッチと位置情報は自分でクリックします（どこを押すかは教えてくれます）。最後に XXD ネットワークチェックで点数を確認します。Clash Verge は先に自分でインストールし、購読を読み込んでおいてください。

```text
「airali VPS」方式で、このパソコンを XXD ネットワークチェックで 100 点になるよう調整してください。

方式：https://github.com/rali-ai/airali-vps
まずこのプロジェクトを私のパソコンにダウンロードし、skills/xiaoxiaodong-computer/SKILL.md を最後まで読んでください。
その手順とルールに厳密に従い、プロジェクトのスクリプトでチェックと変更を行ってください。
設定を変更する前に、変更する項目の一覧を私に伝え、私が同意してから進めてください。
私のパソコンでコマンドを実行できない場合は、そのまま教えてください。コマンドを 1 つずつ手動で入力させないでください。
やり取りは日本語でお願いします。
```

## 出張の前に

- **出発前に設定して、一度テストしておきましょう。** 制限のあるネットワークに着いてからでは、プロジェクトのダウンロードや AI ツールを開くことさえ難しくなることがあります。
- スマホとパソコンの両方にクライアントを入れて購読を読み込み、2 つのノードがどちらもつながるか確認してください。
- 現地のあるネットワークでサーバーにつながらないときは、まず別のネットワークを試します（ホテルの Wi-Fi、モバイルデータ、別の通信会社）。どれもだめなら、その地域でサーバーの IP がブロックされている可能性が高く、設定では直りません。業者に IP の変更を依頼してください。
- 回線は自分と家族だけで使い、人とは共有しないでください。

## あとでサーバーを点検する

下の文章を AI に送ります（`bwg` は自分の名前に）。

```text
「airali VPS」方式で私のサーバーを点検してください：ssh bwg

方式：https://github.com/rali-ai/airali-vps
プロジェクトをダウンロードし、skills/airali-vps/SKILL.md の
「以后的复核和维护」（その後の点検とメンテナンス）の部分を読んでください。
まず点検だけを行い、失敗した項目と原因を教えてください。修正は私が同意してからにしてください。
パスワード、購読 URL、キーはチャットに表示しないでください。やり取りは日本語でお願いします。
```

詳しい資料（[トラブルシューティング](./skills/airali-vps/references/troubleshooting.md)、[設計の説明](./skills/airali-vps/references/design.md)）は現在中国語のみです。AI に読んでもらえます。

## フィードバック・ご提案

For updates and feedback, visit the [airali-vps repository](https://github.com/rali-ai/airali-vps).


## プライバシー

- このプロジェクトには、実在するサーバーの情報は一切含まれていません。
- サーバーごとのパスワード、鍵、購読 URL、API キーは設定時に新しく生成され、サーバーと自分のパソコンにだけ保存されます。AI がチャットに表示することはありません。
- ログイン情報のファイル、購読 URL、キーは、どこにも投稿したりスクリーンショットを撮ったりしないでください。
- セキュリティ上の問題は [SECURITY.md](./SECURITY.md) をご覧ください。

つながるかどうか、速度がどうかは、現地のネットワークとサーバーの回線にも左右されます。このプロジェクトはサーバーが正しく設定されることを保証しますが、どの国のどの通信会社からも同じ IP につながることまでは保証できません。

## ライセンス

[MIT](./LICENSE)
