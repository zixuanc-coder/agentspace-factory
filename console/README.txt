Factory Console v0.3.0 · 工程文件版

1. 解压整个包。直接用 Edge 或 Chrome 打开 console/FactoryConsole.html。Windows 也可双击 console/Install.cmd 安装启动入口。安装仅复制 HTML，请保留解压后的项目文件。
2. 点击顶部「打开工程」，选择包含 project.yaml 的 projects/agentspace 目录。浏览器只需本地读取权限。即便浏览器显示“上传”，程序也不会向网络发送文件。
3. 编辑 processes/rr-analysis/process.yaml 的节点名称并保存，点击「重新读取」。切换浏览器或重新启动后可能需要重新选目录。不支持目录句柄的浏览器每次需重新选择文件夹。
4. 参考 docs/asset-spec.md 与 docs/execution-spec.md 修改资产、特性和执行记录。配置错误会保留原快照。
5. 示例仅用于演示。真实使用前复制工程到公开仓库之外，修改 project.yaml 的 id、name、demo，删除 executions.json，重置模拟资产状态、等级并替换实际内容。禁止提交企业数据或凭据。

旧版用户请先逐项目导出 JSON 备份。新版本保留同一浏览器同一路径下的项目；改路径后可在数据管理里导入。工程文件是只读源，页面编辑会让当前快照变成本地副本，源文件保持不变。重新打开工程可再生成文件快照。页面备份是浏览器快照，不等同于工程目录。升级或迁移还需保存工程原文件。
