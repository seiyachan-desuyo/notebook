# 创建新笔记

根据用户提供的科目和标题，基于以下规范创建一个新的 Markdown 笔记文件。

## 使用方式

```
/newnote 科目名称 笔记标题
```

例如：`/newnote 战略管理 第三章-竞争优势`

---

## 笔记规范（必须严格遵守）

### 文件命名
- 路径：`c:/Users/seiya/Desktop/大三下/{科目名称}/{YYYY-MM-DD}-{标题}.md`
- 如果科目目录不存在，先创建目录

### 完整模板

创建的笔记文件内容如下（替换 `{{标题}}`、`{{科目}}`、`{{日期}}`）：

````markdown
---
title: "{{标题}}"
date: {{日期}}
subject: "{{科目}}"
---

<style>
@import url('https://fonts.googleapis.com/css2?family=ZCOOL+XiaoWei&family=Ma+Shan+Zheng&family=Noto+Serif+SC:wght@400;600;700&display=swap');

@page { size: A4; margin: 2.5cm 2cm 2.5cm 2cm; }

body {
  font-family: 'Noto Serif SC', 'ZCOOL XiaoWei', 'PingFang SC', serif;
  font-size: 14px; line-height: 1.9; color: #2c2c2c;
  max-width: 210mm; margin: 0 auto; padding: 20px; background: #fffef9;
}

h1 { font-family: 'Ma Shan Zheng', cursive; font-size: 2em; color: #c0392b;
  border-bottom: 3px solid #c0392b; padding-bottom: 8px; margin-top: 1.5em; }
h2 { font-family: 'ZCOOL XiaoWei', serif; font-size: 1.5em; color: #1a6b8a;
  border-left: 5px solid #1a6b8a; padding-left: 10px; margin-top: 1.2em; }
h3 { font-size: 1.2em; color: #27ae60; border-bottom: 1px dashed #27ae60; padding-bottom: 4px; }
h4 { font-size: 1.05em; color: #8e44ad; }

mark {
  background: linear-gradient(transparent 40%, #ffe066 40%);
  padding: 0 2px; border-radius: 2px; color: #2c2c2c;
}
u.wave {
  text-decoration: none; border-bottom: 2px wavy #e74c3c; padding-bottom: 1px;
}
.critical {
  background: #fde8e8; color: #c0392b; font-weight: bold;
  padding: 1px 4px; border-radius: 3px; border-left: 3px solid #c0392b;
}
.concept {
  background: #eaf4fb; border-left: 4px solid #2980b9;
  padding: 10px 14px; margin: 12px 0; border-radius: 0 6px 6px 0; font-style: italic;
}
.example {
  background: #eafaf1; border-left: 4px solid #27ae60;
  padding: 10px 14px; margin: 12px 0; border-radius: 0 6px 6px 0;
}
.warning {
  background: #fef9e7; border-left: 4px solid #f39c12;
  padding: 10px 14px; margin: 12px 0; border-radius: 0 6px 6px 0;
}
.doodle {
  font-family: 'Ma Shan Zheng', cursive; background: #fffde7;
  border: 2px dashed #f9a825; border-radius: 12px; padding: 14px 18px;
  margin: 16px 0; position: relative; box-shadow: 3px 3px 0 #f9a825;
}
.doodle::before {
  content: "✏️ 图解"; position: absolute; top: -12px; left: 12px;
  background: #fff9c4; padding: 0 6px; font-size: 0.8em;
  color: #f57f17; border-radius: 4px;
}
.doodle pre {
  font-family: 'Courier New', monospace; font-size: 12px;
  line-height: 1.4; color: #5d4037; margin: 0; white-space: pre;
}
table { width: 100%; border-collapse: collapse; margin: 16px 0; font-size: 13px; }
th { background: #2c3e50; color: white; padding: 8px 12px; text-align: left; }
td { padding: 7px 12px; border-bottom: 1px solid #ddd; }
tr:nth-child(even) { background: #f8f9fa; }
tr:hover { background: #eaf4fb; }
blockquote {
  border-left: 4px solid #9b59b6; background: #f5eef8;
  margin: 12px 0; padding: 10px 16px; border-radius: 0 6px 6px 0;
  color: #6c3483; font-style: italic;
}
code { background: #f0f0f0; padding: 1px 5px; border-radius: 3px;
  font-family: 'Courier New', monospace; font-size: 0.9em; color: #c0392b; }
ul li::marker { color: #2980b9; }
ol li::marker { color: #c0392b; font-weight: bold; }
hr { border: none; border-top: 2px dashed #bdc3c7; margin: 24px 0; }
.red    { color: #e74c3c; } .blue   { color: #2980b9; } .green  { color: #27ae60; }
.orange { color: #e67e22; } .purple { color: #8e44ad; } .teal   { color: #16a085; }
.gray   { color: #7f8c8d; } .pink   { color: #e91e8c; }
.red-b    { color: #e74c3c; font-weight: bold; } .blue-b   { color: #2980b9; font-weight: bold; }
.green-b  { color: #27ae60; font-weight: bold; } .orange-b { color: #e67e22; font-weight: bold; }
.purple-b { color: #8e44ad; font-weight: bold; }
.bg-yellow { background: #fff9c4; padding: 1px 4px; border-radius: 3px; }
.bg-blue   { background: #d6eaf8; padding: 1px 4px; border-radius: 3px; }
.bg-green  { background: #d5f5e3; padding: 1px 4px; border-radius: 3px; }
.bg-red    { background: #fde8e8; padding: 1px 4px; border-radius: 3px; }
.bg-purple { background: #f5eef8; padding: 1px 4px; border-radius: 3px; }
</style>

---

# 📚 {{标题}}

> {{科目}} | 日期：{{日期}} | 章节：

---

## 一、核心概念

<div class="concept">
**定义：**
</div>

---

## 二、知识点详解

### 2.1

<div class="warning">
⚠️ **注意：**
</div>

<div class="example">
📝 **例子：**
</div>

<div class="doodle">
<pre>

</pre>
</div>

---

## 三、对比与总结

| 概念 | 特点 | 说明 |
|------|------|------|
|  |  |  |

---

## 四、重点回顾

1. <mark>重点一</mark> —
2. <u class="wave">重点二</u> —
3. <span class="critical">重点三</span> —

---

> 💡 **课后思考：**

````

---

## 标记语法速查

创建笔记后，向用户展示以下速查表：

| 效果 | 语法 |
|------|------|
| 🟡 黄色荧光笔 | `<mark>文字</mark>` |
| 🔴 红色波浪线 | `<u class="wave">文字</u>` |
| 🚨 红色高亮极重要 | `<span class="critical">文字</span>` |
| 🔵 概念定义框 | `<div class="concept">...</div>` |
| 🟢 例子框 | `<div class="example">...</div>` |
| 🟠 警告框 | `<div class="warning">...</div>` |
| ✏️ 涂鸦图解框 | `<div class="doodle"><pre>ASCII图</pre></div>` |
| 🔤 彩色字体 | `<span class="red">文字</span>` |
| 🔤 加粗彩色 | `<span class="red-b">文字</span>` |
| 🎨 彩色背景块 | `<span class="bg-yellow">文字</span>` |

**字体颜色可选值：** `red` / `blue` / `green` / `orange` / `purple` / `teal` / `pink` / `gray`

**加粗彩色可选值：** `red-b` / `blue-b` / `green-b` / `orange-b` / `purple-b`

**背景色块可选值：** `bg-yellow` / `bg-blue` / `bg-green` / `bg-red` / `bg-purple`

推荐使用支持 HTML 渲染的 Markdown 预览工具（如 VS Code + Markdown Preview Enhanced 插件）以获得最佳效果。
