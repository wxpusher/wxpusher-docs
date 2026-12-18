# WxPusher 消息推送

WxPusher 是实时消息推送平台，可以把脚本或应用的通知发到手机和电脑。给自己发脚本结果、服务器告警或 NAS 提醒，推荐 **极简推送 SPT**。无需注册开发者账号、创建应用、获取 appToken 或 UID。

1. 在 [WxPusher 手机客户端](https://wxpusher.zjiecode.com/download/)的「我的 → SPT」复制令牌，或[扫码获取 SPT](https://wxpusher.zjiecode.com/docs/spt.html#get)。
2. 替换 `SPT_xxx` 后运行下面的命令，在同一账号的客户端消息列表确认收件。

```bash
curl "https://wxpusher.zjiecode.com/api/send/message/SPT_xxx/Hello"
```

令牌和完整测试链接请保密。实际脚本推荐 POST。微信 ClawBot 需绑定并激活。

<picture class="push-flow">
  <source media="(prefers-reduced-motion: reduce)" srcset="docs/imgs/wxpusher-flow-still.webp">
  <img src="docs/imgs/wxpusher-flow.webp" width="864" height="356" alt="服务器备份完成后，脚本调用一次 WxPusher 接口，同一账号的手机和电脑都收到通知">
</picture>

[观看《认识 WxPusher》](https://wxpusher.zjiecode.com/tutorials/?v=intro-mobile&step=overview)

- [给自己发消息与排障](https://wxpusher.zjiecode.com/docs/spt.html)
- [Python、AI 任务、青龙面板和 MoviePilot](https://wxpusher.zjiecode.com/docs/integrations.html)
- [给用户推送、管理订阅、Topic 群发与回调](https://wxpusher.zjiecode.com/docs/api-reference.html)，使用标准推送的 appToken 配合 UID 或 Topic。
- [完整开发文档](https://wxpusher.zjiecode.com/docs/) · [文档源码](docs/README.md) · [OpenAPI](docs/openapi.yaml)
