# 常用复制

> **【站务1号】**
>
> 写文章时反复用到的代码片段。需要时直接复制。

---

## 1. Callout 提示框

### 信息（info）

```liquid
{% callout type="info" %}

{% endcallout %}
```

### 危险 / 警告（danger）

```liquid
{% callout type="danger" icon="fa-solid fa-triangle-exclamation" %}

{% endcallout %}
```

### 成功（success）

```liquid
{% callout type="success" %}

{% endcallout %}
```

### 默认（default）

```liquid
{% callout type="default" %}

{% endcallout %}
```

---

## 2. 更好的 B 站外链

比默认 iframe 更好用的嵌入方式（宽度自适应，高度 500）：

```html
<iframe
  src=""
  scrolling="no"
  border="0"
  frameborder="no"
  framespacing="0"
  width="100%"
  height="500"
  allowfullscreen="true"
  sandbox="allow-top-navigation allow-same-origin allow-forms allow-scripts"
></iframe>
```

---

## 3. 老版阅读须知

折叠式的阅读须知块，点击展开。

```liquid
+++info 阅读须知！(逐个点击呐~)
;;;id3 舒适的BGM
==点开STY精心挑选的MV，把声音调到合适的大小。==
;;;

;;;id3 放松的心情
==这是STY的周记，记录了STY这周遇到的新鲜事儿捏。==
;;;

;;;id3 手边的零食
==推荐魔芋爽等人类猫条。假如你是和STY一样可爱的小猫娘，那快来点巧克力曲奇饼干，二两桂花乌龙茶送服。==
;;;
+++
```

---

## 4. 文本颜色

```html
<font color=""></font>
```

用法：把颜色值填进 `color`，中间放文字。

例如：

```html
<font color="#C1121F">这段是元旦红</font>
```

---

<div style="margin-top:48px;padding-top:20px;border-top:1px solid var(--vp-c-divider);text-align:center;font-size:13px;color:var(--vp-c-text-3)">
本页由 <strong>Clare Logan Halifax</strong> 从站务原始文件转写整理
</div>
