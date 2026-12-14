# 工程文件规范 v1

Console 以所选目录为边界，只读 UTF-8 文件。所有 ID 以英文字母开头，后续可用英文字母、数字、下划线及短横线。一个工程中每个对象的 ID 唯一。调整名称保持原 ID，修改 ID 时同步更新引用。配置总量上限 4 MB，另受浏览器存储容量限制。

## 从原始需求分析开始

1. 打开 [原始需求分析流程](../projects/agentspace/processes/rr-analysis/process.yaml)。将 rr-analysis-match 的 name 改为「存量功能核查」，保存后重新读取。节点的执行记录仍关联在原 ID 上。
2. 在 [资产清单](../projects/agentspace/assets.csv) 新增一行。举例可用 `knowledge-faq,知识,常见问题库,已建设,v1,knowledge/faq.md,已整理首批问答`。
3. 将 knowledge-faq 加入该节点的 deps 方括号内，用英文逗号分隔。在对应生产节点的 produces 中加入相同 ID，重新读取即可查看生产消费关系。
4. 复制任意流程子目录，保留文件名 process.yaml，修改流程 ID、节点 ID、order 和依赖。Console 自动发现所有 processes 下一级子目录的 process.yaml。删除流程前应清理相关执行记录。

## 目录与字段

- project.yaml 包含 id、name、demo。demo 填 true 或 false。同 ID 重新读取会替换同一个文件快照，复制为新项目时务必先换 ID。
- 每条流程包含 id、domain、name、order、input、output、activities。按 order 从小到大排序，同序号按路径排序。每个节点的 id、name、deps 必填。input、output、gate、target、produces 可选。target 用未知或 L0 到 L4。节点按书写顺序执行展示，分支编排暂不解析。
- YAML 仅支持示例所用子集。顶层无缩进，节点首行两个空格加短横线和空格，后续字段四个空格。deps 和 produces 使用单行 [id1, id2]，无依赖填 []。文本写单行，特殊字符请使用 JSON 风格双引号。注释放独立行。暂不支持多行块、锚点、行内注释或其他嵌套。
- assets.csv 保留首行。类型可选 Agent、Workflow、Skill、知识、工具、模板、规范、评估。状态可选缺失、已建设、已验证。来源仅记录文件路径或 URL，不会访问链接、执行脚本或验证文件内容。版本、来源和说明可留空。缺失资产也需要登记。
- [features.csv](../projects/agentspace/features.csv) 每行一个特性。根节点 parent 留空，子节点 parent 填父 ID。不能循环或在同一父节点下重名。五列对应需求、设计、开发、测试、发布。空值按未知处理。L0 人工，L1 AI 辅助，L2 AI 执行后人工验收，L3 条件自主，L4 全自主。
- CSV 用英文逗号分列，含逗号或换行的单元格用双引号包围，内部双引号写两次。页面上的旧 CSV 导入导出用于编辑浏览器项目，列格式不同，请勿覆盖工程 CSV。

## 建设指标

分母取所有节点 deps 引用的资产 ID 去重集合。已建设和已验证均计入完整度分子，只有已验证计入验证覆盖率。仅在 produces 中出现的资产不计入分母。缺少依赖声明时没有分母，界面显示横线。能力等级只统计叶子特性的自评，不代表实际交付认证。
