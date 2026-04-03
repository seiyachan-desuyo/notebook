# 笔记样式规范

创建笔记时，在文件顶部粘贴以下 `<style>` 块，然后按照下方规范书写内容。

---

## 字体

- 正文：`Noto Serif SC`（圆润衬线）
- 大标题 h1：`Ma Shan Zheng`（手写风）
- 二级标题 h2：`ZCOOL XiaoWei`
- 页面尺寸：A4，边距 2.5cm / 2cm

---

## 标题颜色

| 级别 | 颜色 | 说明 |
|------|------|------|
| h1 | 🔴 `#c0392b` 红色 + 下边框 | 章节大标题 |
| h2 | 🔵 `#1a6b8a` 蓝色 + 左边框 | 主要知识点 |
| h3 | 🟢 `#27ae60` 绿色 + 虚线下边框 | 子知识点 |
| h4 | 🟣 `#8e44ad` 紫色 | 细分内容 |

---

## 重要内容标记

| 效果 | 语法 | 用途 |
|------|------|------|
| 🟡 黄色荧光笔 | `<mark>文字</mark>` | 重要关键词 |
| 🔴 红色波浪线 | `<u class="wave">文字</u>` | 需特别注意 |
| 🚨 红底极重要 | `<span class="critical">文字</span>` | 必考/核心 |

---

## 彩色字体

语法：`<span class="颜色">文字</span>`

| class | 颜色 |
|-------|------|
| `red` | 🔴 红 |
| `blue` | 🔵 蓝 |
| `green` | 🟢 绿 |
| `orange` | 🟠 橙 |
| `purple` | 🟣 紫 |
| `teal` | 🩵 青 |
| `pink` | 🩷 粉 |
| `gray` | ⚫ 灰（次要信息）|

加粗版在 class 后加 `-b`，如 `red-b`、`blue-b`。

---

## 行内背景色块

语法：`<span class="bg-颜色">文字</span>`

可选：`bg-yellow` / `bg-blue` / `bg-green` / `bg-red` / `bg-purple`

---

## 内容框

| 框类型 | 语法 | 用途 |
|--------|------|------|
| 🔵 概念定义 | `<div class="concept">...</div>` | 定义、概念 |
| 🟢 例子 | `<div class="example">...</div>` | 案例、例题 |
| 🟠 警告 | `<div class="warning">...</div>` | 注意事项 |
| ✏️ 涂鸦图解 | `<div class="doodle"><pre>ASCII</pre></div>` | 流程图、结构图 |

---

## Style 块（每篇笔记顶部粘贴）

```html
<style>
@import url('https://fonts.googleapis.com/css2?family=ZCOOL+XiaoWei&family=Ma+Shan+Zheng&family=Noto+Serif+SC:wght@400;600;700&display=swap');
@page { size: A4; margin: 2.5cm 2cm 2.5cm 2cm; }
body { font-family: 'Noto Serif SC', 'ZCOOL XiaoWei', serif; font-size: 14px; line-height: 1.9; color: #2c2c2c; max-width: 210mm; margin: 0 auto; padding: 20px; background: #fffef9; }
h1 { font-family: 'Ma Shan Zheng', cursive; font-size: 2em; color: #c0392b; border-bottom: 3px solid #c0392b; padding-bottom: 8px; margin-top: 1.5em; }
h2 { font-family: 'ZCOOL XiaoWei', serif; font-size: 1.5em; color: #1a6b8a; border-left: 5px solid #1a6b8a; padding-left: 10px; margin-top: 1.2em; }
h3 { font-size: 1.2em; color: #27ae60; border-bottom: 1px dashed #27ae60; padding-bottom: 4px; }
h4 { font-size: 1.05em; color: #8e44ad; }
mark { background: linear-gradient(transparent 40%, #ffe066 40%); padding: 0 2px; border-radius: 2px; color: #2c2c2c; }
u.wave { text-decoration: none; border-bottom: 2px wavy #e74c3c; padding-bottom: 1px; }
.critical { background: #fde8e8; color: #c0392b; font-weight: bold; padding: 1px 4px; border-radius: 3px; border-left: 3px solid #c0392b; }
.concept { background: #eaf4fb; border-left: 4px solid #2980b9; padding: 10px 14px; margin: 12px 0; border-radius: 0 6px 6px 0; font-style: italic; }
.example { background: #eafaf1; border-left: 4px solid #27ae60; padding: 10px 14px; margin: 12px 0; border-radius: 0 6px 6px 0; }
.warning { background: #fef9e7; border-left: 4px solid #f39c12; padding: 10px 14px; margin: 12px 0; border-radius: 0 6px 6px 0; }
.doodle { background: #fffde7; border: 2px dashed #f9a825; border-radius: 12px; padding: 14px 18px; margin: 16px 0; position: relative; box-shadow: 3px 3px 0 #f9a825; }
.doodle::before { content: "✏️ 图解"; position: absolute; top: -12px; left: 12px; background: #fff9c4; padding: 0 6px; font-size: 0.8em; color: #f57f17; border-radius: 4px; }
.doodle pre { font-family: 'Courier New', monospace; font-size: 12px; line-height: 1.4; color: #5d4037; margin: 0; white-space: pre; }
.red { color: #e74c3c; } .blue { color: #2980b9; } .green { color: #27ae60; } .orange { color: #e67e22; } .purple { color: #8e44ad; } .teal { color: #16a085; } .gray { color: #7f8c8d; } .pink { color: #e91e8c; }
.red-b { color: #e74c3c; font-weight: bold; } .blue-b { color: #2980b9; font-weight: bold; } .green-b { color: #27ae60; font-weight: bold; } .orange-b { color: #e67e22; font-weight: bold; } .purple-b { color: #8e44ad; font-weight: bold; }
.bg-yellow { background: #fff9c4; padding: 1px 4px; border-radius: 3px; } .bg-blue { background: #d6eaf8; padding: 1px 4px; border-radius: 3px; } .bg-green { background: #d5f5e3; padding: 1px 4px; border-radius: 3px; } .bg-red { background: #fde8e8; padding: 1px 4px; border-radius: 3px; } .bg-purple { background: #f5eef8; padding: 1px 4px; border-radius: 3px; }
table { width: 100%; border-collapse: collapse; margin: 16px 0; font-size: 13px; }
th { background: #2c3e50; color: white; padding: 8px 12px; text-align: left; }
td { padding: 7px 12px; border-bottom: 1px solid #ddd; }
tr:nth-child(even) { background: #f8f9fa; }
blockquote { border-left: 4px solid #9b59b6; background: #f5eef8; margin: 12px 0; padding: 10px 16px; border-radius: 0 6px 6px 0; color: #6c3483; font-style: italic; }
code { background: #f0f0f0; padding: 1px 5px; border-radius: 3px; font-family: 'Courier New', monospace; font-size: 0.9em; color: #c0392b; }
ul li::marker { color: #2980b9; }
ol li::marker { color: #c0392b; font-weight: bold; }
hr { border: none; border-top: 2px dashed #bdc3c7; margin: 24px 0; }
</style>
```
