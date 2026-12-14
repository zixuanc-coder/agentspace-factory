# AgentSpace 组织级研发与黑灯工厂实践

## Factory Console v0.3.0

下载仓库并解压，用 Edge 或 Chrome 打开 [FactoryConsole.html](console/FactoryConsole.html)，点击「打开工程」并选择 [projects/agentspace](projects/agentspace) 目录。修改文件后点击「重新读取」，无需改代码、安装依赖或重新打包。

| 需要调整 | 修改文件 |
| --- | --- |
| 项目名称与示例标记 | [project.yaml](projects/agentspace/project.yaml) |
| 研发流程、节点顺序与依赖 | [每条流程一个 process.yaml](projects/agentspace/processes) |
| 资产状态、来源与版本 | [assets.csv](projects/agentspace/assets.csv) |
| 特性树和阶段等级 | [features.csv](projects/agentspace/features.csv) |
| 作业、Task、验收与纠错 | [executions.json](projects/agentspace/executions.json) |

从 [原始需求分析](projects/agentspace/processes/rr-analysis/process.yaml) 开始，修改 rr-analysis-match 的 name，保存后重新读取，在画布中查看第三个节点。

[工程文件规范](docs/asset-spec.md) · [执行记录规范](docs/execution-spec.md) · [安装与迁移](console/README.txt)

所有随附状态和作业均为示例。真实项目请保存在公开仓库之外，切勿提交实际备份、企业数据、执行日志或凭据。

## 工程目录

- [organization](organization/) · 团队分工与协作机制
- [agents](agents/) · 角色与小队配置
- [workflows](workflows/) · 端到端研发流程
- [skills](skills/) · 可复用技能
- [projects](projects/) · 项目实践与复盘
