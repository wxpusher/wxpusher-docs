# 托管 CSS / JS

想给应用的消息详情页加上自己的样式或交互脚本，可以把 CSS / JS 托管在 WxPusher。资源挂在应用下，审核通过后**自动插入该应用消息详情页的正文 iframe**，发送消息时无需附带资源引用。

> 发送时会清理正文中的 `<script>` 标签。

## 怎么用

1. 打开电脑端管理后台，在顶部选好应用，进入 **[【应用管理 → 代码托管】](https://wxpusher.zjiecode.com/admin/main/app/hosted)**，点「新建托管资源」，填写名称，选择 CSS 或 JS（不会默认选中，请按实际选择），粘贴代码或选择本地文件，点「提交」。
2. **提交前请先在本地完成代码测试**：审核通过后，已发出的消息重新打开时也会加载资源。确认后页面会等待审核结果，通常几秒到几十秒。超过 60 秒会提示「审核中，请稍后查看审核结果」，可以稍后在列表里查看；如果提示需要人工复审，请[联系客服](https://wxpusher.zjiecode.com/contact.html)处理。
3. 审核通过后，资源变为「已上线」。打开该应用的消息（包括已经发出的消息）时，资源会自动加载到正文 iframe。

手机 App 里只能查看说明，管理功能只在电脑端提供。迁移期间，可以通过[预览新版详情页](#/message-detail-preview)测试已上线的托管资源。

## 插入到哪里

- **范围**。启用正文沙箱的详情页会把所属应用的已上线资源插入正文 iframe。文本、HTML、Markdown 消息都适用。冻结、下线、删除后，重新打开页面时停止加载该资源。
- **CSS**。放在 iframe 的 `<head>` 中，下载完成后应用。样式作用于 iframe 内的元素，标题、来源、时间和页脚位于外层详情页。覆盖正文的默认样式时遵循正常的 CSS 优先级。
- **JS**。放在 iframe 的 `<body>` 末尾，异步加载。同一个应用的多个 JS 各自下载，执行顺序不固定。

下面是正文 iframe 的内部结构示意。`v` 是资源最近一次上线的时间，代码更新后会自动变化。

```html
<!DOCTYPE html>
<html>
<head>
  <!-- WxPusher 正文脚本和默认样式略 -->
  <link rel="stylesheet"
        href="https://static.zjiecode.com/wxpusher/hosted/ha_xxxxxxxxxxxxxxxx.css?v=1762401234567"
        media="print" data-wxp-hosted-css>
</head>
<body>
  <div id="wxp-root" class="article-content">消息正文</div>
  <script src="https://static.zjiecode.com/wxpusher/hosted/ha_yyyyyyyyyyyyyyyy.js?v=1762401234567" async></script>
</body>
</html>
```

## 例子

**CSS** 可以用 iframe 内的 `.article-content` 或消息正文自定义的类名来匹配元素。

```css
.article-content .order-card {
  border: 1px solid #eee;
  border-radius: 8px;
  padding: 12px;
}
.article-content .order-card .price {
  color: #f44336;
  font-weight: bold;
}
```

配合发送的 HTML 消息正文：

```html
<div class="order-card">订单 #1024 <span class="price">¥ 99.00</span></div>
```

**JS** 的 `document` 指向正文 iframe。操作正文元素前先判断 `document.readyState`，避免在元素尚未解析时执行。

```js
(function () {
  function init() {
    document.querySelectorAll('.article-content .copy-btn').forEach(function (btn) {
      btn.addEventListener('click', function () {
        btn.textContent = '已点击';
      });
    });
  }
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
```

## 审核规则

托管 JS 在正文 iframe 内执行，审核从严。以下代码提交后会直接判为不通过：

| 类型 | 不允许 |
|---|---|
| 混淆、压缩 | 混淆过的代码（如大量 `_0x1234` 标识符、长串编码、`eval(function(p,a,c,k,e…`）；单行超过 1000 个字符且几乎没有空白的压缩代码。请提交可读的源码 |
| 动态执行 | `eval(`、`new Function(`、`setTimeout` / `setInterval` 传字符串、`String.fromCharCode` 一次拼 20 个以上字符 |
| 敏感接口 | App 原生桥（`window.wxpusher`、`webkit.messageHandlers`、`wxPusherApi`）、`document.cookie`、`localStorage`、`sessionStorage`、`indexedDB` |
| CSS | `@import`、`expression(`、`behavior:`、`-moz-binding`、`url(javascript:…)` |
| 其他 | 加载外部脚本、把页面内容或用户信息发到外部、伪造登录或支付界面、挖矿、强制跳转、违法违规内容 |

上面前四类是固定规则，编辑代码时页面会实时提示。

## 修改代码

- 修改代码就是提交一个新版本，同样要审核。**新版本审核通过前，线上继续使用当前版本**；通过后自动覆盖，已经发出的消息重新打开时也会使用新版本。
- 新版本不通过时，线上版本不受影响。详情里能看到不通过的原因，修改后可以再次提交；认为判断有误的，可以申请一次人工复核。
- 每个版本都按完整代码审核，不只看改动的部分。

## 状态说明

| 资源状态 | 含义 | 会不会插入详情页 |
|---|---|---|
| 未上线 | 还没有版本通过审核 | 不会 |
| 已上线 | 有审核通过的线上版本 | 会 |
| 已冻结 | 站长临时处置，文件已删除，可以恢复 | 不会 |
| 已下线 | 站长永久处置，不能恢复，也不能再提交 | 不会 |
| 已删除 | 你删除了这个资源 | 不会 |

| 版本审核状态 | 含义 |
|---|---|
| 审核中 | 正在审核 |
| 人工复审中 | 需要人工复审，或者你申请了人工复核；请[联系客服](https://wxpusher.zjiecode.com/contact.html)处理，说明资源名称和版本号 |
| 审核通过 | 已成为线上版本 |
| 审核不通过 | 违反审核规则，详情里能看到原因 |
| 已作废 | 审核中你又提交了新版本，这一版不再处理 |

## 限制

- 单个文件最大 100 KB（按 UTF-8 字节计算）。
- 每个应用最多 5 个资源（已删除、已下线的不算）。
- 每个账号每天最多提交 20 次（不通过的也算），同一时间只能有 1 个版本在审核。

## 常见问题

**为什么被判为混淆？** 规则会把大量 `_0x` 开头的变量、很长的十六进制或 Base64 串、连续的 `\x` / `\u` 转义当作混淆。请提交打包前的源码，长数据放到消息正文里或拆开写。

**审核通过了，详情页里没生效？** 确认资源挂在发这条消息的应用下，并且状态是「已上线」。CSS 选择器需要匹配 iframe 里的元素。JS 可以按上面的例子处理 `document.readyState`。

**已经发出的消息，为什么不再加载这个资源了？** 资源被删除、冻结或下线后，文件会从 CDN 删除，消息详情页也立即不再插入它。
