# 发布检查

在发布前运行：

powershell -ExecutionPolicy Bypass -File tools\check_visibility.ps1

如果存在 `status: ready` 但未标记 `visibility: public` 的文件，脚本会失败并列出文件。
