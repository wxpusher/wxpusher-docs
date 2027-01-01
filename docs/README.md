<a id="快速开始"></a>

# 用 SPT 给自己发消息

WxPusher 把程序发出的通知送到手机和电脑。给自己发消息只需一个 **SPT（个人推送令牌）**，无需注册开发者账号、创建应用或安装 SDK。

1. 在 [WxPusher App](https://wxpusher.zjiecode.com/download/) 的「我的 → SPT」复制令牌，或[扫码获取 SPT](https://wxpusher.zjiecode.com/docs/spt.html#get)。
2. 用令牌替换 `SPT_xxx`，在浏览器打开链接，就能在同一账号的客户端收到 `Hello`。

```text
https://wxpusher.zjiecode.com/api/send/message/SPT_xxx/Hello
```

每次打开或刷新都会发送消息，**请勿分享完整链接**。

<a href="#/?id=spt">查看 SPT 示例</a> · <a href="#/?id=standard">给用户推送</a>

<a id="介绍"></a>
<a id="什么是wxpusher"></a>

# WxPusher 是什么？ :id=overview

[WxPusher](https://wxpusher.zjiecode.com/) 是实时消息推送平台，基础推送永久免费。比如，数据库备份结束时，脚本发出一次 HTTP 请求，手机和电脑就能同时收到「服务器备份完成」。

<picture class="push-flow">
  <source media="(prefers-reduced-motion: reduce)" srcset="imgs/wxpusher-flow-still.webp">
  <img src="imgs/wxpusher-flow.webp" width="864" height="356" data-no-zoom alt="服务器备份完成后，脚本调用一次 WxPusher 接口，同一账号的手机和电脑都收到通知">
</picture>

<a class="video-guide" href="/tutorials/?v=intro-mobile&amp;step=overview" target="_blank" rel="noopener noreferrer">认识 WxPusher · 1 分 39 秒</a> <a href="/tutorials/" target="_blank" rel="noopener noreferrer">全部视频教程</a>

除了给自己发提醒，你也可以让用户订阅应用或主题。比如，商城给下单的顾客发快递单号，或者给订阅了某款商品的人发到货通知。

手机和电脑可以登录同一账号接收消息。想在微信里接收提醒，还需要在 App 内绑定微信 ClawBot，并在微信里激活。

<a id="_2种发送方式"></a>

# 怎么选择推送方式？ :id=choose

| 需求 | 接入方式 | 发送时提供 |
| --- | --- | --- |
| 个人脚本、定时任务、服务器告警或给家人发提醒 | <a href="#/?id=spt">极简推送 SPT</a> | SPT 和消息内容，一次最多 10 个 SPT |
| 订单提醒、按用户或主题订阅、群发和回调 | <a href="#/?id=standard">标准推送</a> | appToken 配合 UID 或 Topic，以及消息内容 |

两种凭证不能互换。以后需要管理订阅时，另建应用并让用户订阅，已有 SPT 无法转换为 UID 或 appToken。

<a class="video-guide" href="/tutorials/?v=choose-mobile&amp;step=choose" target="_blank" rel="noopener noreferrer">按收件人和参数选择推送方式</a>

# 消息接收通道

[下载 WxPusher 客户端](https://wxpusher.zjiecode.com/download/)，登录接收消息的账号并开启通知权限。手机和桌面客户端均已开源。消息中的 `url` 还可以用[自定义 URL Scheme](url-scheme.md)打开第三方 App。

## 全平台下载 :id=app-download

<a class="video-guide" href="/tutorials/?v=intro-mobile&amp;step=platforms" target="_blank" rel="noopener noreferrer">手机和电脑支持哪些平台？</a>

| 平台 | 形态 | 推送方式 | 是否开源 |
| :--- | :--- | :--- | :--- |
| Android（小米/华为/荣耀/OPPO/VIVO/魅族等） | 手机 App | 各厂商系统推送，后台免保活 | ✅ 开源 |
| iOS | 手机 App | APNs 苹果系统推送 | ✅ 开源 |
| 鸿蒙 HarmonyOS Next | 手机 App | Push Kit 系统级推送，后台免保活 | ✅ 开源 |
| macOS | 桌面客户端 | WebSocket 长连接 + 系统通知 | ✅ 开源 |
| Windows | 桌面客户端 | WebSocket 长连接 + 系统通知 | ✅ 开源 |
| Linux | 桌面客户端 | WebSocket 长连接 + 系统通知 | ✅ 开源 |

也可以用手机扫码下载。

>![扫码下载客户端](imgs/app-download-qrcode.png  ':size=100')

## APP效果预览

登录后可以在消息列表查看通知，点开消息阅读详情。

用户登录|消息列表|消息详情|个人中心
:--:|:--:|:---:|:---:
![登录](imgs/login.jpg  ':size=250')|![消息列表](imgs/message-list.jpg  ':size=250')|![消息详情](imgs/message-detail.jpg  ':size=250')|![个人中心](imgs/profile.jpg  ':size=250')

## iOS苹果客户端

已经支持iPhone手机，支持APNs后台推送，用户体验更佳，支持iOS 14+，下载方式如下：
- 打开AppStore（苹果应用商店），搜索：WxPusher，下载安装
- [点击这里的链接](https://apps.apple.com/cn/app/wxpusher%E6%B6%88%E6%81%AF%E6%8E%A8%E9%80%81%E5%B9%B3%E5%8F%B0/id6444387603)，直接打开并下载应用

![iOS客户端](imgs/ios-list.jpg  ':size=500')

## Android客户端

### 应用下载
目前Android客户端已经适配国内主要厂商，支持厂商后台推送，无须保持后台运行也可以接收消息。
- 下载链接
[https://wxpusher.zjiecode.com/download/](https://wxpusher.zjiecode.com/download/)

- 扫码下面二维码下载

>![Android客户端](imgs/app-download-qrcode.png  ':size=100')

### 当前厂商适配情况

各大应用市场搜索【WxPusher】或者 【WxPusher消息推送平台】 可以下载

| 品牌\市场 | 后台推送支持情况 | 应用市场上架 |
| :--- | :--- | :--- |
| 小米 | ✅ 完全支持后台接收消息 | ✅是 |
| 华为 | ✅ 完全支持后台接收消息 | ✅是 |
| 苹果 | ✅ 完全支持后台接收消息 | ✅是 |
| 荣耀 | ✅ 完全支持后台接收消息 | ✅是 |
| OPPO | ✅ 完全支持后台接收消息 | ✅是 |
| VIVO | ✅ 完全支持后台接收消息 | ✅是 |
| 魅族 | ✅ 完全支持后台接收消息 | ✅是 |
| 其他安卓手机 | ⚠️ 已实现后台保活接收消息 | - |
| 应用宝 | - | ✅是 |

## 鸿蒙客户端（HarmonyOS Next）

面向 **HarmonyOS Next（纯鸿蒙）** 的原生客户端，使用 ArkTS + ArkUI 开发，与 Android / iOS 功能对齐。

- **系统级推送**：直接对接鸿蒙 **Push Kit**，无需后台保活即可接收消息，体验更佳；
- **下载方式**：在华为应用市场（AppGallery）搜索「WxPusher消息推送平台」，或前往[下载页](https://wxpusher.zjiecode.com/download/)；
- **开源仓库**：<a href="https://github.com/wxpusher/wxpusher_app_harmoney" target="_blank">https://github.com/wxpusher/wxpusher_app_harmoney</a>

## 桌面客户端（macOS / Windows / Linux）

面向电脑用户的桌面客户端，基于 Electron + React 构建，**macOS、Windows、Linux 三大系统全覆盖**，开着电脑就能实时收消息，体验稳定完整。

- **实时推送**：主进程维护 WebSocket 长连接接收消息，并以系统通知提醒；
- **完整能力**：扫码登录、消息列表 / 搜索 / 已读 / 批量删除、消息详情、桌面托盘后台驻留、开机自启、自动更新；
- **下载方式**：前往[下载页](https://wxpusher.zjiecode.com/download/)，提供 苹果电脑（Apple 芯片 / Intel）dmg、Windows exe、Linux deb / rpm 安装包；
- **开源仓库**：<a href="https://github.com/wxpusher/wxpusher-desktop" target="_blank">https://github.com/wxpusher/wxpusher-desktop</a>

## 微信 ClawBot（iLink）推送渠道

除 App 内各厂商推送、APNs、WebSocket 长连接等通道外，WxPusher 还支持通过 **微信ClawBot**（微信龙虾渠道）向已绑定用户发送文本通知。
>目前仅支持发送消息，暂不支持上行消息。

- **使用方式**：用户在 **WxPusher App** 内按引导完成微信 ClawBot（iLink）绑定（在我的-推送渠道-绑定微信ClawBot，可以参考<a target="_blank" rel="noopener noreferrer" href="https://mp.weixin.qq.com/s/lYVNMLRtTNNjKKD7NLZxiA">微信 ClawBot（iLink）绑定说明</a>）。
- **与 API 的关系**：开发者侧仍使用既有的发送接口；是否走 iLink 由用户是否在 App 中绑定并启用该渠道决定，**不改变极简推送或标准推送的发送方式**。
- **渠道侧限制（重要）**：用户每在微信侧 **激活** 该渠道后，**24 小时内通过该通道最多接收 10 条推送**；用尽后需用户向 ClawBot **回复任意内容** 再次激活，方可继续通过该通道接收；渠道即将失效时，用户可能在 App 或微信侧收到激活提醒。
- **说明**：上述条数与时效来自微信平台 iLink 能力与 WxPusher 投递策略，与下文「单次请求的 UID 数量、全站发送 QPS」等**接口级限制相互独立**。

<a id="微信clawbot效果预览"></a>

微信内收到推送的预览 | 渠道激活方式（示意）
:--:|:--:
![微信 ClawBot 消息预览](imgs/ilink-preview.png  ':size=280') | ![微信 ClawBot 激活方式](imgs/ilink-active.png  ':size=280')

## 客户端开源

WxPusher 各端客户端均已开源，欢迎查看、审计源码，也欢迎提交 PR 参与共建：

- **Android / iOS 客户端**：<a href="https://github.com/wxpusher/wxpusher-app" target="_blank">https://github.com/wxpusher/wxpusher-app</a>
- **鸿蒙客户端（HarmonyOS Next）**：<a href="https://github.com/wxpusher/wxpusher_app_harmoney" target="_blank">https://github.com/wxpusher/wxpusher_app_harmoney</a>
- **桌面客户端（macOS / Windows / Linux）**：<a href="https://github.com/wxpusher/wxpusher-desktop" target="_blank">https://github.com/wxpusher/wxpusher-desktop</a>

WxPusher 由四川思明今创科技有限公司提供。各端均采用「四川思明今创科技有限公司客户端开源协议」，可自由查看和审计全部源代码，具体条款以各仓库的 LICENSE 为准。

# 极简推送 SPT :id=spt

SPT（Simple Push Token）用来指定收件人，无需 appToken 或 UID。持有令牌的人可以给该账号发消息。请勿把令牌放进公开仓库、截图、日志或 AI 对话。

## 获取SPT

<a class="video-guide" href="/tutorials/?v=simple&amp;step=get-spt" target="_blank" rel="noopener noreferrer">在哪里获取 SPT？</a>


在手机「我的 → SPT」复制当前令牌，或用微信扫描下方二维码，按提示获取以 `SPT_` 开头的完整令牌。

![获取SPT](https://wxpusher.zjiecode.com/api/qrcode/RwjGLMOPTYp35zSYQr0HxbCPrV9eU0wKVBXU1D5VVtya0cQXEJWPjqBdW3gKLifS.jpg  ':size=200')

在其他系统展示获取入口时，可以引用以下永久二维码地址。

<textarea readonly style="width:100%;height:60px;">
https://wxpusher.zjiecode.com/api/qrcode/RwjGLMOPTYp35zSYQr0HxbCPrV9eU0wKVBXU1D5VVtya0cQXEJWPjqBdW3gKLifS.jpg
</textarea>

<a id="发送消息-1"></a>

## 用 SPT 发送消息

<a class="video-guide" href="/tutorials/?v=intro-mobile&amp;step=one-line-send" target="_blank" rel="noopener noreferrer">用一行 curl 命令发送提醒</a>

**GET 试发**

在手机「我的 → SPT → 使用示例」点「复制链接」，用浏览器打开即可试发。也可以在终端运行下面的命令。

```bash
curl "https://wxpusher.zjiecode.com/api/send/message/SPT_xxx/Hello"
```

路径中的令牌和正文需分别做 URL 编码。GET 按 HTML 处理正文，完整链接可能留在浏览器历史和访问日志里。正式脚本、含斜杠或较长的消息建议用 POST。

**POST 发送**

向 `https://wxpusher.zjiecode.com/api/send/message/simple-push` 提交 `application/json`。给一个人发送只需要两个字段。

```json
{"spt":"SPT_xxx","content":"备份完成"}
```

给少量收件人发送，用 `sptList` 传数组。

```json
{"sptList":["SPT_xxx","SPT_yyy"],"content":"备份完成","summary":"任务提醒","contentType":1}
```

- `spt` 与 `sptList` 至少提供一个。两者一起传时合并去重，最多 10 个不同令牌。
- `content` 必填，最多 40000 个字符。原文和转换后的 HTML 均不能超过 65535 个 UTF-8 字节，超限返回 `1001`。详见<a href="#/?id=limit">限制说明</a>。
- `contentType` 可选，默认 `1` 纯文本，也可用 `2` HTML（只传 body 内的内容）或 `3` Markdown。
- `summary` 可选，最长 100 个字符。省略时取正文开头，各端展示长度可能不同。
- `url` 可选，最长 1000 个字符，支持[自定义 URL Scheme](url-scheme.md)。以 `javascript:`、`vbscript:`、`data:` 开头的链接会被忽略。

## 验证接收

检查顶层 `code`、`data` 中的目标数量和每个目标的 `code`。`1000` 表示相应任务已受理，实际收件请以客户端消息列表为准。若有失败，检查 `msg` 和对应目标的 `status`。响应可能含 SPT，请先脱敏再分享。

[查看 Python 脚本、AI 任务与服务器告警示例](https://wxpusher.zjiecode.com/docs/integrations.html) · [通知排障](https://wxpusher.zjiecode.com/docs/spt.html#check)

# 标准推送 API :id=standard
需要订阅、群发或回调时使用本节。只给自己发通知，可直接使用<a href="#/?id=spt">极简推送 SPT</a>。

<a id="demo演示程序"></a>

## 标准推送演示

[在线演示](https://wxpusher.zjiecode.com/demo/)使用 UID 指定收件人，适合体验标准推送。请在自己的系统中调用正式 API，勿直接调用演示程序发送业务消息。

[演示源码](https://github.com/wxpusher/wxpusher-sdk-java/) · [管理后台](https://wxpusher.zjiecode.com/admin/)　<a class="video-guide" href="/tutorials/?v=intro-mobile&amp;step=mobile-console" target="_blank" rel="noopener noreferrer">手机上的开发者后台在哪里？</a>

## 名词解释
- 应用

对应你的一个项目 ，主要用来做鉴权，资源隔离等（类比使用高德地图SDK、微信登录等，都会先新建一个应用），每个应用拥有独立的名字，二维码，回调地址，调用资源，鉴权信息等。使用标准推送时，需要先新建一个应用。

简单的理解，你有一个抢火车票的项目，抢到票了需要给用户发送信息；你还有一个服务器报警的项目，服务器有异常的时候，给相关负责人发送信息，这2个的用途是不一样的，你就可以创建2个应用来分别发送他们的信息。

用户可以通过二维码或者链接关注这个应用，关注我们会把用户的UID回调给你指定的服务器，你可以通过UID给这个用户发送信息。
- 主题(Topic)

主题(Topic)是应用下面，一类消息的集合，比如创建了一个优惠相关的应用，用来给用户推送各种优惠信息，但是不同的用户关注的优惠信息不同，一部分人关注淘宝的，一部分人关注京东的。这种场景下，你就可以创建一个淘宝的主题，再创建一个京东的主题，发送信息的时候，直接发送到对应的主题即可，每个主题都有对应的订阅链接和二维码，用户订阅这个主题以后，就能接收这个主题下的信息了。

Topic只能无差别群发，不能针对用户定制消息，用户关注以后，无回调信息 。
- 应用和主题(Topic)的对比

项目|应用|主题(Topic)
:--:|:--:|:---:
概念|应用是一个独立的个体|主题属于应用，调用主题需要使用对应应用的APP_TOKEN授权
关注方式|订阅链接、二维码、订阅暗号，见<a href="#/?id=subscribe-methods">让用户订阅应用/主题</a>|订阅链接、二维码、订阅暗号
发送群体|通过UID一对一发送|消息发送主题后，主题再分发给关注主题的用户，属于群发

- 各种二维码

项目|应用二维码|主题二维码
:--:|:--:|:---:
用途|用于微信用户关注应用，用户只有关注了你的应用，<br />你才能拿到他的UID，才能给他发送信息|用于订阅主题，用户订阅主题以后，你不能拿到它的UID
动静态|默认动态二维码|默认动态二维码

**动态二维码**：二维码链接不会变，但是二维码图形会变 ，因此只能使用动态二维码链接，不对截图、打印等。

**静态二维码**：二维码链接和图形都不变，可以随意使用。

- APP_TOKEN

应用的身份标志，这个只能开发者你本人知道 ，拥有APP_TOKEN，就可以给对应的应用的用户发送消息 ，所以请严格保密，不要发送到github之类的地方。
- UID
  
WxPusher 用户的标识。在标准推送中，使用 UID 指定已订阅应用的收件人。

## 快速接入

本节介绍标准推送。个人脚本请看<a href="#/?id=spt">极简推送 SPT</a>。

### 整体架构

在接入之前，你可以看一下架构图，有助于你理解单发，群发的区别。
![系统架构](imgs/structure.png )

### 注册并且创建应用
  
[https://wxpusher.zjiecode.com/admin/](https://wxpusher.zjiecode.com/admin/) ，使用微信扫码登录，无需注册，新用户首次扫码自动注册。

<a class="video-guide" href="/tutorials/?v=application-mobile&amp;step=create-app" target="_blank" rel="noopener noreferrer">创建表单怎么填？</a>

创建一个应用，如下图：

![创建应用](imgs/create_app.png  ':size=250')

事件回调地址可以留空。未配置时，服务器不会收到订阅事件，用户订阅后仍可从后台用户列表核对 UID。详见<a href="#/?id=callback">回调说明</a>。

设置URL：可以不填写，填写以后，用户在微信端打开「我的订阅」，可以直接跳转到这个地址，并且会携带uid作为参数，方便做定制化页面展示。

联系方式：可以不填写，告诉用户，如何联系到你，给你反馈问题。

关注提示：用户关注或者扫应用码的时候发送给用户的提示，你可以不填写，Wxpusher会提供一个默认文案。你也可以在用户关注回调给你UID的时候，再主动推送一个提示消息给用户。

说明：描述一下，你的应用，推送的是啥内容，用户通过链接关注，或者在微信端查看的时候可以看到。

### 获取appToken
在你创建应用的过程中，你应该已经看到appToken，如果没有保存，可以通过下面的方式重置它。

打开应用的后台[https://wxpusher.zjiecode.com/admin/](https://wxpusher.zjiecode.com/admin/)，从左侧菜单栏，找到appToken菜单，在这里，你可以重置appToken，请注意，重置后，老的appToken会立即失效，调用接口会失败。

![获取appToken](imgs/appToken.png  ':size=350')

### 让用户订阅应用/主题 :id=subscribe-methods
用户订阅（关注）你的应用/主题以后，你才能给他发送消息：按 UID 一对一发送，用户需要订阅你的应用；按主题群发，用户需要订阅这个主题。应用和主题都有 3 种订阅方式，按要发布的地方选：

<a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=methods" target="_blank" rel="noopener noreferrer">链接和二维码怎么选？</a>

订阅方式|适合发布在|用户要做什么
:--|:--|:--
订阅链接|公众号菜单、微信聊天、手机网页、App 里的按钮|点一下链接，微信、手机浏览器、App、电脑都能走通
二维码|公众号文章、电脑网页、桌面客户端、PPT、海报|微信二维码用微信扫码；通用二维码手机相机也能扫，适合印刷
订阅暗号|论坛、聊天群、小红书、口头传播|在 WxPusher App 里输入暗号，例如「订单发货提醒」

- 在管理后台获取：应用在「应用管理 → 关注订阅」，主题在「主题管理」列表里点主题的「关注订阅」。
- 配置事件回调后，用户订阅应用时你的服务器会收到<a href="#/?id=subscribe-callback">用户关注回调</a>，拿到 UID；订阅主题没有回调，也不能带 extra。
- 用户不需要先装 App，订阅后会被引导下载；以前发出去的订阅链接和二维码继续可用。
- 订阅链接可以拼 `?extra=xxx`，用户订阅后通过<a href="#/?id=subscribe-callback">用户关注回调</a>带回，用于账号绑定、渠道统计等。**链接上的 extra 用户能改，用于账号绑定等场景时请加签验证**，或者改用<a href="#/?id=create-qrcode">创建参数二维码</a>返回的 `link`。

<a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=enter-code" target="_blank" rel="noopener noreferrer">收到暗号后怎么订阅？</a>

每种方式的适用场景和用户流程、extra 的用法与加签验证代码、回调来源和老链接兼容，详见：[WxPusher 订阅方式说明](subscribe-methods.md)。

### 获取UID
按 UID 单发前，先确认收件人订阅的是当前应用。仅订阅主题的用户需要通过主题接收群发。

- **收件人** 在 WxPusher 客户端「我的」查看自己的 UID。
- **开发者** 在电脑或手机开发者后台切换到对应应用，打开「用户列表」核对订阅者的 UID。
- **业务账号绑定** 可以<a href="#/?id=create-qrcode">创建参数二维码</a>，通过应用订阅回调或<a href="#/?id=query-uid">查询扫码结果</a>取得 UID。请在服务端验证绑定关系。

<a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=receiver-uid" target="_blank" rel="noopener noreferrer">在哪里看自己的 UID？</a> <a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=admin-uid" target="_blank" rel="noopener noreferrer">电脑后台怎样核对订阅用户？</a>

### 发送消息
拿到UID以后，配合应用的appToken，然后调用发送接口发送消息。

<a class="video-guide" href="/tutorials/?v=send&amp;step=send-user" target="_blank" rel="noopener noreferrer">先在后台试发一条</a>

## HTTP接口说明

所有接口均已经支持https。

### 发送消息 :id=send-msg
- POST接口
  POST接口是功能完整的接口，推荐使用。

  Content-Type:application/json
  
  地址：https://wxpusher.zjiecode.com/api/send/message

  请求数据放在body里面，具体参数如下：

  __JSON不支持注释，发送的时候，需要删除注释。__

  > **content 长度限制**：原始 `content` 最多 40000 个字符，并且按 UTF-8 编码后不能超过 65535 字节。服务端还会校验清理、转换后的 HTML 是否超过 65535 字节；Markdown、HTML 标签、换行和特殊字符都可能使转换后的内容变长。超限时接口返回业务码 `1001`，不会创建发送任务。中文通常占 3 字节，emoji 通常占 4 字节，可使用 JavaScript 的 `new TextEncoder().encode(content).length` 估算原文 UTF-8 字节数。

  ```json
  {
    "appToken":"AT_xxx",//必传
    "content":"<h1>H1标题</h1><br/><p style=\"color:red;\">欢迎你使用WxPusher，推荐使用HTML发送</p>",//必传
    //消息摘要；接口侧最长100，可以不传，不传默认截取 content 前面内容。各端通知/卡片实际展示可能更短（如部分场景约20字）。
    "summary":"消息摘要",
    //内容类型 1表示文字  2表示html(只发送body标签内部的数据即可，不包括body标签，推荐使用这种) 3表示markdown 
    "contentType":2,
    //发送目标的topicId，是一个数组！！！，也就是群发，使用uids单发的时候， 可以不传。
    "topicIds":[ 
        123
    ],
    //发送目标的UID，是一个数组。注意uids和topicIds可以同时填写，也可以只填写一个。
    "uids":[
        "UID_xxxx"
    ],
    //原文链接，可选，最长1000字符；支持自定义URL Scheme打开第三方App，点击通知直接打开需用户在App内设置；javascript:、vbscript:、data: 开头的链接会被忽略，消息照常发送
    "url":"https://wxpusher.zjiecode.com", 
    //是否验证订阅时间，true表示只推送给付费订阅用户，false表示推送的时候，不验证付费，不验证用户订阅到期时间，用户订阅过期了，也能收到。
    //verifyPay字段即将被废弃，请使用verifyPayType字段，传verifyPayType会忽略verifyPay
    "verifyPay":false, 
    //是否验证订阅时间，0：不验证，1:只发送给付费的用户，2:只发送给未订阅或者订阅过期的用户
    "verifyPayType":0 
}
  ```
  自定义 Scheme 的用法见[使用说明](url-scheme.md)。

  html格式的消息（contentType=2），支持通过标签复制，复制的语法如下：
  ```html
  <copy style="这里可以写复制按钮的style" data-clipboard-text="需要复制到剪贴板的内容">
        复制按钮的文字
  </copy>

  一个例子如下，style默认可以不写：
  <copy data-clipboard-text="被复制的内容">
        复制
  </copy>
  ```


<a class="video-guide" href="/tutorials/?v=python&amp;step=push-script" target="_blank" rel="noopener noreferrer">下载并填写 push.py</a> 示例使用正式接口，运行前请核对环境与收件人。

返回数据说明：
```json
{
    "code": 1000, //状态码，非1000表示有异常
    "msg": "处理成功",//提示消息
    "data": [ //每个uid/topicid的任务创建结果，是一个数组，可能有多个
        {
            "uid": "UID_xxx",//用户uid
            "topicId": null, //主题ID
            "messageContentId": 2123,//本次受理的所有目标共享一个消息内容 ID，可用于删除消息。
            "code": 1000, //1000表示发送任务创建成功，不代表消息已送达
            "status": "创建发送任务成功"
        }
    ],
    "success": true
}

```
**如何判断标准发送接口的结果**

GET 与 POST 都需要检查业务码。发送给 UID 时，用户需要有效订阅当前应用。发送给主题时，主题须属于当前应用，且至少有一条已开启、未移除、未拉黑的订阅。人数展示可能有延迟，接口会按发送时的订阅状态判断。

| 结果 | 顶层 `code` | 建议处理 |
|---|---|---|
| 全部受理 | 1000 | 每个目标的 `code` 都为 1000，无需重发 |
| 部分受理 | 1000 | 逐项查看 `data`，只处理失败目标，整批重发会导致重复推送 |
| 全部目标被拒绝 | 1001 | 不创建发送任务，不生成消息详情链接。请根据 `msg` 和各项 `status` 修复原因后再发 |

只有受理的目标才有可用的 `messageContentId` 和 `url`。当主题没有有效订阅时，先核对主题 ID、订阅列表及订阅开关，避免循环重试。关键词、付费条件等也可能导致目标被过滤。设备状态、实际投递时的订阅状态及通道策略仍会影响收件结果。

以下示例适用于通过 HTTP 或 SDK 获取的标准发送响应。参数或鉴权错误可能没有 `data`。

```python
def check_send_result(result):
    items = result.get("data") or []
    if result.get("code") != 1000 or not items:
        print(result.get("msg") or "请检查发送参数和接收对象")
    for item in items:
        if item.get("code") != 1000:
            print(item.get("uid") or item.get("topicId"), item.get("status"))
```

<a class="video-guide" href="/tutorials/?v=python&amp;step=results" target="_blank" rel="noopener noreferrer">如何判断每个目标是否受理？</a>

- GET接口
  GET接口是对POST接口的阉割，主要是为了某些情况下调用方便，只支持对文字（contentType=1）的发送，举例：
  ```
  https://wxpusher.zjiecode.com/api/send/message/?appToken=AT_xxx&content=123&uid=UID_xxx&url=http%3a%2f%2fwxpusher.zjiecode.com
  ```
  请求参数支持：appToken、**uid**、**topicId**、content、url、verifyPayType ，其中content和url请进行urlEncode编码。

  GET接口只支持发送一个uid或者topicId，推荐使用POST接口

### 查询状态

发送状态查询已停用，请停止调用或轮询旧接口。

返回的 `messageContentId` 用于删除消息落地页内容。接口及每个目标的业务码 `1000` 仅表示发送任务已受理，不代表消息已送达。

以下旧地址保留兼容响应，不再查询发送状态：

- `GET /api/send/query/status`：忽略 `sendRecordId` 参数，缺失、空值或非法值均返回停用提示。
- `GET /api/send/query/{messageId}`：包括 `null`、`undefined` 等路径值，均返回停用提示。

响应示例：

```json
{
    "code": 1001,
    "msg": "发送状态查询已停用，请停止调用或轮询此接口。发送接口返回成功仅表示任务已受理，不代表消息已送达；此提示不表示消息发送失败。"
}
```

此停用提示不表示消息发送失败，请勿据此自动重发消息。

### 删除消息

请求方式：DELETE

说明：消息发送以后，可以调用次接口删除消息，但是请注意，只能删除用户点击详情查看的落地页面，已经推送到用户的消息记录不可以删除。

请求地址：https://wxpusher.zjiecode.com/api/send/message?messageContentId=${messageContentId}&appToken=${appToken}

参数说明：
- messageContentId 发送接口返回的消息内容 ID。同一次请求中受理的目标共享一个 ID。删除后，这些用户都无法再查看消息正文。
- appToken 应用鉴权的AppToken，和发送消息用的appToken是一样的 


### 创建参数二维码 :id=create-qrcode

<a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=bind-qr" target="_blank" rel="noopener noreferrer">如何将 UID 与会员关联？</a>

有一种场景，就是需要知道当前是谁扫描的二维码，比如：论坛帖子有新消息需要推送给用户，这个如果用户扫码关注，你需要知道是谁扫的二维码，把论坛用户ID和Wxpusher用户的UID绑定，当论坛用户ID有新消息时，推送给Wxpusher用户。这种场景就需要带参数的二维码。

请求方式：POST

请求地址：https://wxpusher.zjiecode.com/api/fun/create/qrcode

ContentType：application/json

说明：创建带参数二维码，用户扫码以后，会在回调里面带上参数，参考<a href="#/?id=callback">回调说明</a>

请求body:

```json
{
    "appToken":"xxx",   //必填，appToken,前面有说明，应用的标志
    "extra":"xxx",      //必填，二维码携带的参数，最长64位
    "validTime":1800    //可选，二维码的有效期，默认30分钟，最长30天，单位是秒
}
 
```

返回值 `data` 中的 `link` 是带这个 extra 的<a href="#/?id=subscribe-methods">订阅链接</a>（extra 存在服务端，用户改不了），有效期和二维码相同，可以直接发给用户，或者自己生成二维码。

### 查询扫码用户UID :id=query-uid

<a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=scan-result" target="_blank" rel="noopener noreferrer">用 data.code 查询扫码结果</a>

用户扫描参数二维码后，设置了回调地址，我们会通过回调地址把用户的UID推送给你的服务，具体见<a href="#/?id=callback">回调说明</a>，推荐使用这种回调的方式。

但是部分用户场景简单，或者没有后端服务，比如客户端软件，使用很不方便，因此我们增加了这个查询接口，通过上面的<a href="#/?id=create-qrcode">创建参数二维码</a>接口创建一个二维码，你会拿到一个二维码的code，用此code配合这个接口，可以查询到最后一次扫描参数二维码用户的UID。

<font color="red">轮训时间间隔不能小于10秒！！禁止死循环轮训，用户退出后，必须关闭轮训，否则封号。</font>

请求方式：GET

请求地址：https://wxpusher.zjiecode.com/api/fun/scan-qrcode-uid

请求参数(Query):
 - code 创建参数二维码接口返回的code参数。

一个例子
```
https://wxpusher.zjiecode.com/api/fun/scan-qrcode-uid?code=xxxxx
```

### 查询用户列表V2 :id=user-list
你可以通过本接口，分页查询到所有关注应用和关注主题的用户。

请求方式：GET

说明：获取到所有关注应用/主题的微信用户用户信息。**需要注意，一个微信用户，如果同时关注应用，主题，甚至关注多个主题，会返回多条记录。**

请求地址：https://wxpusher.zjiecode.com/api/fun/wxuser/v2

请求参数：
 - appToken 应用密钥标志
 - page  请求数据的页码
 - pageSize 分页大小，不能超过100
 - uid 用户的uid，可选，如果不传就是查询所有用户，传uid就是查某个用户的信息。
 - isBlock 查询拉黑用户，可选，不传查询所有用户，true查询拉黑用户，false查询没有拉黑的用户
 - type 关注的类型，可选，不传查询所有用户，0是应用，1是主题。
返回数据：
```json
{
    "code": 1000,
    "msg": "处理成功",
    "data": {
        "total": 40,//总数
        "page": 1,//当前页码
        "pageSize": 20,//页码大小，
        "records": [
            {
                "uid": "UID_xxx",//用户uid
                "appOrTopicId":111,//用户关注的应用或者主题id，根据type来区分
                "headImg": "",//新用户微信不再返回 ，强制返回空
                "createTime": 1603540859285,//创建时间
                "nickName": "",//新用户微信不再返回 ，强制返回空
                "reject": false,//是否拉黑
                "id": 47361,//id，如果调用删除或者拉黑接口，需要这个id
                "type": 0,//关注类型，0：关注应用，1：关注topic
                "target": "WxPusher官方",//关注的应用或者主题名字
                "payEndTime":0 // 0表示用户不是付费用户，大于0表示用户付费订阅到期时间，毫秒级时间戳
            }
        ]
    },
    "success": true
}
```

### 删除用户
你可以通过本接口，删除用户对应用，主题的关注。

请求方式：*DELETE*

说明：你可以删除用户对应用、主题的关注，删除以后，用户可以重新关注，如不想让用户再次关注，可以调用拉黑接口，对用户拉黑。

请求地址：https://wxpusher.zjiecode.com/api/fun/remove

请求参数(Query)：
 - appToken 应用密钥标志
 - id  用户id，通过用户查询接口可以获取

返回数据：
```json
{
    "code": 1000,
    "msg": "处理成功",
    "data": "删除成功",
    "success": true
}
```

### 拉黑用户
你可以通过本接口，可以拉黑用户

请求方式：*PUT*

说明：拉黑以后不能再发送消息，用户也不能再次关注，除非你取消对他的拉黑。调用拉黑接口，不用再调用删除接口。

请求地址：https://wxpusher.zjiecode.com/api/fun/reject

请求参数(Query)：
 - appToken 应用密钥标志
 - id  用户id，通过用户查询接口可以获取
 - reject 是否拉黑，true表示拉黑，false表示取消拉黑

返回数据：
```json
{
    "code": 1000,
    "msg": "处理成功",
    "data": "删除成功",
    "success": true
}
```


## SDK调用

为了方便快速接入，各位热心的开发者贡献了很多接入SDK，[https://github.com/wxpusher/wxpusher-client](https://github.com/wxpusher/wxpusher-client).

**SDK是开发者们贡献，可能不包括最新的API或者功能，功能以本文的的HTTP接口为准，也欢迎你提PR给我们。**

# 第三方系统对接

## 脚本、服务器告警与 AI 任务

只给自己发消息，直接用 SPT 即可。参考 [Python 标准库示例](https://wxpusher.zjiecode.com/docs/integrations.html#python) 和 [AI 任务完成通知](https://wxpusher.zjiecode.com/docs/integrations.html#agent)。

## 万能发送接口（任意系统的 Webhook）

阿里云云监控、腾讯云可观测、Grafana、Uptime Kuma、GitHub 等系统，大多只需要填一个 Webhook 地址，但每个系统发出的数据格式都不一样。在管理后台 **【[消息管理 → 万能发送接口](https://wxpusher.zjiecode.com/admin/main/message/adapter)】** 生成一个地址填进去，JSON、表单、XML、纯文本都能接收，整理好后推送到手机和电脑。原本推送给钉钉机器人、Server酱、Bark 的脚本，换个地址就能用。

内置规则不够用时，可以自己配置解析规则：粘贴一段对方发来的数据，点选字段就能生成模板，实时预览效果，使用非常简单。

![配置解析规则](imgs/auto_adapter/auto_adapter_3.png  ':size=800')

详细介绍：[WxPusher 万能消息发送接口](auto-adapter.md)。

## 青龙面板

青龙面板已经支持 WxPusher，可将定时脚本的执行结果、失败告警等通知推送到手机和电脑。

个人定时任务通知可参考[青龙面板使用 WxPusher 极简推送教程](qinglong-wxpusher-spt.md)，扫码获取 SPT 后填入青龙面板即可。

青龙面板需要按用户或主题管理通知时，选择<a href="#/?id=standard">标准推送</a>。

## MoviePilot

MoviePilot（NAS 媒体库自动化管理工具）可以通过 WxPusher 插件，把下载、入库、订阅、系统告警等通知推送到手机和电脑。

个人 NAS 通知可参考[MoviePilot 使用 WxPusher 推送通知教程](moviepilot-wxpusher-spt.md)，在插件市场安装「WxPusher消息通知」，扫码获取 SPT 后填入即可。

如果需要给多人群发，也可以在插件里切换为<a href="#/?id=standard">标准推送</a>，使用应用、UID、主题等更完整的能力。

# 回调说明 :id=callback

> 请注意：只有标准推送才支持回调

当用户关注应用或者发送命令消息到公众号的时候，WxPusher会将消息推送给你。
如果你没有后台服务，也可以轮训，参考<a href="#/?id=query-uid">查询扫码用户UID</a>接口。



## 用户关注回调 :id=subscribe-callback
配置事件回调后，用户订阅应用时，WxPusher 会向你的服务器发送含 UID 的事件。未配置时仍可从后台用户列表核对 UID。订阅主题不会触发应用关注回调。

<a class="video-guide" href="/tutorials/?v=subscribe-mobile&amp;step=callback" target="_blank" rel="noopener noreferrer">订阅后服务器会收到什么？</a>

回调的使用POST方法，数据格式如下：
```json
{
    "action":"app_subscribe",//动作，app_subscribe 表示用户关注应用回调，后期可能会添加其他动作，请做好兼容。
    "data":{
        "appId":123,//创建的应用ID
        "appKey":"AK_xxxxxx", //关注应用的appKey，请不要再使用，将来可能会被删除
        "appName":"应用名字",
        "source":"scan", //用户关注渠道，scan表示扫码关注，link表示链接关注，command表示通过消息关注应用，code表示输入订阅暗号，install_restore表示下载 App 后还原订阅，后期可能还会添加其他渠道。
        "userName":"", //新用户微信不再返回 ，强制返回空
        "userHeadImg":"",//新用户微信不再返回 ，强制返回空
        "time":1569416451573, //消息发生时间
        "uid":"UID_xxxxxx", //用户uid
        "extra":"xxx",    //用户扫描带参数的二维码，二维码携带的参数。扫描默认二维码为空
        "extraFrom":"api" //extra 的来源：api 接口创建（用户改不了）、link 链接上直接拼（可能被修改）、install_restore 下载 App 后高置信还原；没有 extra 时为空
    }
}
```

## 付费状态回调
对于消息产品，如果用户付费或者退款以后，开发者可能需要感知到用户的付费订阅状态。

因此当用户的付费订阅状态变化的时候，会通过下面的回调消息通知你，你可以在收到通知的时候，通过<a href="#/?id=user-list">查询用户列表V2</a>查询到用户的订阅到期时间等信息。

```json
{
    "action":"order_pay",//动作，表示用户付费或者退款。后期可能会添加其他动作，请做好兼容。
    "data":{
        "addTime":86400000,//付费增加的时间，毫秒。退款是负数，表示减少的订阅时间。
        "amount":50,//金额，单位分，退款是负数
        "appId":30630, //发生的应用id
        "createTime":1664118481675,//发生时间，毫秒级时间戳
        "prodId":12,//产品id
        "tradeNo":"202209252308016755383125546",//支付或者退款的交易号，和用户微信账单中的商户号对应
        "type":1,//1表示付款，2表示退款
        "uid":"UID_xxxxxxx"//发生用户的uid
    }
}
```


## 上行消息（用户发送消息回调）
目前WxPusher已经支持指令类的上行消息，用户发送指令，WxPusher会将指令消息回调给开发者。

- 标准指令
  
  指令的格式为：**#{appID} 内容**  ，比如给[演示程序](https://wxpusher.zjiecode.com/demo/)发送消息，可以发送：#97 测试 ，注意中间有一个空格。

- 订阅指令
  
  如果只发送appID：**#{appID}**，比如：#97 ，后面没有内容，表示关注appID为97的应用。

- 简化指令
  
  如果只发送内容：xxx ，比如：重启服务器 ，这个时候又分为2种情况：
  - 只订阅了一个应用，会直接发送给给这个默认应用
  - 订阅了多个应用，这个时候用户会提示用户选择，在手机端可以直接点击完成操作。

appID可以在管理后台，[应用管理-应用信息](https://wxpusher.zjiecode.com/admin/main/app/appInfo)-应用id 查看。

![获取应用信息](imgs/app-info.png  )


回调使用POST方法，数据格式如下：
```json
{
    "action":"send_up_cmd",//动作，send_up_cmd 表示上行消息回调，后期可能会添加其他动作，请做好兼容。
    "data":{
        "uid":"UID_xxx",//用户uid
        "appId":97, //应用id
        "appName":"WxPusher演示",//应用名称
        "time":1603002697386,//发生时间
        "content":"内容" //用户发送的内容
    }
}
```

# 系统对接：跳转到你的系统 :id=setting-url-sign

**系统对接**让用户可以从 WxPusher 一键进入你的系统，跳转时**自动携带用户身份 `uid`**，并可用「验证密钥」做签名防伪造，让用户可以无缝登录，修改设置等作定制化功能。常用于打开控制台、进入会员中心、uid推送下的推送设置等场景。

## 在管理后台配置

在管理后台 **[【应用管理 → 系统对接】](https://wxpusher.zjiecode.com/admin/main/app/systemIntegration)** 里配置以下字段，配置完用户端就会出现进入你系统的入口：

| 配置项 | 说明 |
|------|------|
| 你的系统名称 | 入口显示的文字，如「演示系统」 |
| 你的系统LOGO图标 | 入口显示的图标，正方形、≤500KB、PNG/JPG/WEBP；不配置就不显示图标 |
| 你的系统入口 | 用户点击后跳转的目标地址，**要求公网可以访问**；只有配置了此项，入口才会显示 |
| 验证密钥 | 可选。配置后跳转参数会带 HMAC 签名，供你校验来源真实、防伪造防重放（见「三、验证签名」） |

## 入口显示在哪里

配置好「你的系统入口」后，用户可以从以下位置进入你的系统：

| 入口位置 | 说明 | 示意图 |
|------|------|------|
| 关注 / 订阅引导页 | 打开<a href="#/?id=subscribe-methods">订阅链接</a>看到的订阅页面。支持添加 `jump=auto` 参数：当满足「用户已登录 + 已订阅该应用 + 配置了系统入口」时，页面会自动携带uid等参数跳转到你的系统，用户无需再点一次，比如：https://wxpusher.zjiecode.com/api/s/K7M3QX?jump=auto 。以前的 `/app/#/follow?type=1&id=141` 链接仍然可以打开，会自动转到新的订阅页面  | ![关注订阅页](../imgs/share-to-follow-app.jpg ':size=170') |
| App 订阅详情页 | WxPusher App「我的订阅 → 订阅详情」页 | ![订阅详情页](../imgs/app-subscribe-detail.jpg ':size=170') |
| App 扩展功能 Tab | WxPusher App 底部「扩展功能」Tab | ![扩展功能](../imgs/app-ext-func.jpg ':size=170') |

> 请注意，只有用户订阅了你的应用，才会显示你的系统入口！！！

## 跳转链接与 uid

用户点击入口时，WxPusher 会跳转到你配置的地址，并在链接上携带该用户的 `uid`，你的系统拿到 `uid` 即可识别用户身份、提供对应服务。

- **未配置验证密钥**：链接只带明文 `uid`，如 `https://your.site/setting?uid=UID_xxx`。
- **配置了验证密钥**：链接会额外带 `ts / nonce / sv / sign` 签名参数（见「四、验证签名」）。

> 强烈建议添加验证密钥，否则请求uid可能被伪造，需要你自行负责。

## 验证签名（防伪造、防重放）

为了让你的系统**验证请求来源真实、并防止链接被伪造和重放**，在「系统对接」里配置一个只有你知道的 `验证密钥`。配置后，WxPusher 会用该密钥对跳转参数做 HMAC-SHA256 签名。

> 若不配置 `验证密钥`，跳转链接只携带明文 `uid`、不带签名（兼容旧行为），强烈建议添加验证密钥。

### 跳转链接携带的参数

| 参数 | 说明 |
|------|------|
| `uid` | 用户 uid，由服务端按登录态解析下发，客户端无法伪造 |
| `ts` | 毫秒时间戳 |
| `nonce` | 随机字符串 |
| `sv` | 签名版本号，当前固定为 `1` |
| `sign` | HMAC-SHA256 签名，十六进制小写 |

例如：`https://your.site/setting?uid=UID_xxx&ts=1731000000000&nonce=abc123...&sv=1&sign=9f8e...`

### 验签步骤（第三方系统）
1. 校验 `ts`：`abs(当前毫秒时间 - ts) <= 10 分钟`，超出则拒绝（防止旧链接被重复使用）。
2. 在有效期内缓存并校验 `nonce` 是否重复出现，重复则拒绝（防重放）。
3. 取除 `sign` 外的全部签名参数（`uid`、`ts`、`nonce`、`sv`）。
4. 按参数名（key）升序排序，拼成 `k1=v1&k2=v2&...` 的字符串（不含末尾 `&`），记为 `canonical`。
5. `sign = HMAC_SHA256(canonical, 你后台配置的验证密钥)`，输出为十六进制小写字符串。
6. 用你计算的 `sign`与链接里的 `sign` 比对，一致表示可信，否则就是伪造的。

### 各语言示例

**Java**

```java
String canonical = "nonce=" + nonce + "&sv=" + sv + "&ts=" + ts + "&uid=" + uid; // 注意按 key 升序
Mac mac = Mac.getInstance("HmacSHA256");
mac.init(new SecretKeySpec(settingSignKey.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
byte[] bytes = mac.doFinal(canonical.getBytes(StandardCharsets.UTF_8));
StringBuilder sb = new StringBuilder();
for (byte b : bytes) sb.append(String.format("%02x", b));
String sign = sb.toString();
```

**Node.js**

```javascript
const crypto = require('crypto');
// 参数按 key 升序拼接，排除 sign
const canonical = `nonce=${nonce}&sv=${sv}&ts=${ts}&uid=${uid}`;
const sign = crypto.createHmac('sha256', settingSignKey).update(canonical).digest('hex');
```

**Python**

```python
import hmac, hashlib
# 参数按 key 升序拼接，排除 sign
canonical = f"nonce={nonce}&sv={sv}&ts={ts}&uid={uid}"
sign = hmac.new(settingSignKey.encode(), canonical.encode(), hashlib.sha256).hexdigest()
```

# 消息过滤 :id=filter-keywords

订阅用户可以按关键字过滤收到的消息：选「仅接收」或「拒绝接收」包含关键字的消息，匹配消息摘要和正文，不区分大小写。开发者可以在管理后台 **[【应用管理 → 应用信息】](https://wxpusher.zjiecode.com/admin/main/app/appInfo)** 给应用和主题预置一组关键字，用户设置过滤时直接勾选，不用自己手写。

详细介绍：[消息过滤与开发者预置关键字](message-filter-keywords.md)。

# 托管 CSS/JS :id=hosted-css-js

在管理后台 **[【应用管理 → 代码托管】](https://wxpusher.zjiecode.com/admin/main/app/hosted)** 为应用提交 CSS / JS。审核通过后，资源会自动加载到该应用消息详情页的正文 iframe。

详细介绍：[托管 CSS / JS 的使用、审核规则与限制](hosted-css-js.md)。

# 消息产品收费

> 请注意：只有标准推送才支持消息产品收费

<p style="font-size:1.1em;font-weight:600">请注意，此收费是指：消息开发者，通过WxPusher向消息接收者收费，<font color="red">而不是指WxPusher向开发者或者用户收费</font>。</p>

![收费流程](imgs/pay_flow.png  )

作为开发者，<font color="red">你负责提供有价值的消息，我们负责帮你赚钱变现</font>。

接入的流程如下：

## 创建消息产品
消息产品是对单发的应用消息，群发的主题消息的包装，可以把多个消息，包装到一个消息产品下进行销售。


> 请注意，我们暂时不接受股票、期权、债券、基金等的策略推荐类消息上架

> 你需要注意一个概念，我们销售的是产品绑定的资源，比如一般无差别群发的，就绑定到主题上；一对一通过uid发送的，就绑定到应用上。


![创建产品](imgs/create_product.jpg  )

请注意，目前产品创建后，不支持修改，请填写清楚后再提交。

提交后，请联系客服微信「wxpusher-kefu」进行审核，付费价格策略等商谈，完成后可以上架到消息市场，用户可以直接在消息市场支付购买。

## 消息市场
说明|消息市场|消息产品列表|消息产品介绍
:--:|:--:|:--:|:--:
示例|![创建应用](imgs/market.jpg  ':size=250')|![创建应用](imgs/product-list.jpg  ':size=250')|![创建应用](imgs/product-detail.jpg  ':size=250')

## 付费信息查询

通过<a href="#/?id=user-list">查询用户列表V2</a>可以查询用户信息，其中payEndTime就是用户的订阅到期时间。

## 付费消息标记

包装为产品的应用或者主题，在发送消息的时候，可以区分本条消息是否只有付费订阅期内的用户才收得到。
根据verifyPayType字段来做区别
 - verifyPayType=0，表示本条消息，不验证付费状态，发送给所有用户
 - verifyPayType=1，表示本条消息，只发送给付费订阅期内的用户
 - verifyPayType=2，表示本条消息，只发送给未订阅或者付费订阅过期的用户

具体可以查看<a href="#/?id=send-msg">发送消息的接口</a>说明，没有关联消息产品的应用或者主题，verifyPayType字段无效，可以不用传递。

## 授权查询 :id=query-pay-end-time

你需要注意一个概念，我们销售的是产品绑定的资源，所以查询的是资源对应的到期时间。比如一般无差别群发的，就绑定到主题上；一对一通过uid发送的，就绑定到应用上，查询的分别是订阅主题或者应用的到期时间。


请求方式：GET

说明：用户某个用户在在某个资源上的到期时间，因为一个产品可以绑定多个资源，所以返回的是一个数组（但是一般不会绑定多个）。

请求地址：https://wxpusher.zjiecode.com/api/product/query-pay-end-time?uid={uid}&prodId={产品id}

参数说明：
- uid 用户的uid
- prodId 产品的id，请注意大小写

响应参数：
```
{
    "code": 1000,
    "msg": "处理成功",
    "data": [
        {
            "resourceType": 2, //资源类型，1对1uid发送的应用为1，群发主题为2
            "resourceID": 123, //应用id或者主题id
            "payEndTime": 1737560859272 //用户付费订阅到期时间，毫秒级的时间戳
        }
    ],
    "success": true
}
```

## 授权验证流程

如果你的是软件产品，请接入WxPusher的授权，这样方便用户购买后，和对应的到期时间绑定。
一般的验证流程是：
- 获取到用户的UID，一般有2种方式：
  - 用户输入UID
  - 通过<a href="#/?id=create-qrcode">参数二维码</a>让用户扫码获取到用户的UID
- 用户打开软件，调用UID我们的<a href="#/?id=query-pay-end-time">授权查询接口</a>，查询用户付费到期时间.
- 如果有效期内就让用户进入软件，否则就显示产品二维码，让用户扫码续费。


## 特别说明
1. 我们目前不接收股票、期货的策略推荐类消息上架；
2. 同一种消息，我们仅上架一个，请不要重复提交；
3. 如果你是新接入，你可以先联系微信客服wxpusher-kefu，确定可以上架，再进行开发，避免浪费时间；
4. 提交后，为了尽快审核，你可以主动联系微信客服wxpusher-kefu沟通；
5. 上架后，请持续服务，连续3天不推送消息，系统会发消息提醒你，连续6天不提送消息，系统自动下架产品。

# 限制说明 :id=limit
WxPusher是免费的推送服务，为了能更好的服务大家，这里说明一下系统相关数据限制
- 消息发送，必须合法合规，发送违规违法欺诈等等非正常消息，可能被封号；
- WxPusher推送的是实时消息，时效性比较强，过期以后消息也就没有价值了，目前WxPusher会为你保留7天的数据 ，7天以后不再提供可靠性保证，会不定时清理历史消息；
- 单条消息的 `content` 同时受两项限制：原文不超过 **40000 个字符**，且按 UTF-8 编码后不超过 **65535 字节**；服务端清理、转换后的 HTML 也不能超过 **65535 个 UTF-8 字节**。中文通常占 3 字节、emoji 通常占 4 字节，Markdown、HTML 标签、换行和特殊字符可能使转换结果变长；超限时返回业务码 `1001`，不会创建发送任务；
- `summary` 不超过 **100 个字符**（各端展示可能截断，不宜过长）；`url` 不超过 **1000 个字符**；
- 单条请求最多 **`uids` 2000 个**、**`topicIds` 5 个**；
- 单个 UID 每日接收上限约为 **20000 条**，应用、主题和极简推送共用。超过后暂停写入消息列表和各渠道提醒。约超过 **3000 条**后，设备通知栏暂停提醒，消息列表仍可接收。次日恢复。
- **微信公众号提醒**分批开放。关注 WxPusher 服务号后可在「推送渠道」中管理，无需安装 App。符合分类条件的应用、主题和极简推送共用每人每日 **10 次**公众号调用额度，失败也计入，北京时间零点重置。关闭或额度用尽不影响消息列表及其他渠道。
- 发送消息接口默认限流约为 **每 10 秒最多 20 次调用（约合 2 QPS）**，超过会被拦截；部分应用可申请更高配额。若发送量大，建议使用主题群发，或在单次请求中附带多个 `uid`。

> 本文档由 WxPusher 官方维护，最后更新于 2026-12-18。接口字段、限制和线上行为以本文档为准。
