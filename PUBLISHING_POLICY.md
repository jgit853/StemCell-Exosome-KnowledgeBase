---
title: 内容可见性与发布规则
type: policy
status: active
updated_at: 2026-01-20
---

# 内容可见性与发布规则

## 目标
避免内部运营资料被公开展示，确保仅发布适合消费端的内容。

## 规则（双保险）
1. **目录白名单**：仅发布 `publish/public` 输出目录中的内容。
2. **可见性标记**：只有 `visibility: public` 的文档可进入输出目录。

## 默认策略
- 未标记 `visibility` 的内容一律视为 `internal`。
- `status: ready` 不代表可公开，必须同时标记 `visibility: public`。

## 发布流程（推荐）
1. 在文档 frontmatter 中设置 `visibility: public`。
2. 运行 `tools/publish_public.ps1` 生成公开内容目录。
3. 网站仅同步 `publish/public`。

## 备注
- `visibility: internal` 用于运营、销售、内训、话术等资料。
- 公开内容必须通过合规检查。
