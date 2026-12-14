# 执行记录规范 v1

Process 是业务流程，Activity 是其中一个固定作业节点。executions.json 用 JSON 数组记录真实发生的作业实例。文件可省略，空数组表示尚未登记作业。参考 [示例](../projects/agentspace/executions.json)。

以下是一条独立示例。将它放在数组中，以英文逗号分隔其他记录。

```json
{
  "id": "example-run-101",
  "date": "2026-12-14",
  "work": "RR-101",
  "activity": "rr-analysis-match",
  "feature": "feature-event",
  "tasks": ["T-11", "T-12"],
  "mode": "人机协同",
  "result": "通过",
  "actual": ["knowledge-spec", "knowledge-release-notes"],
  "snapshot": "Spec v3，Release Note v2",
  "trace": "T-11 检索失败，T-12 重试。产物见 artifacts/RR-101.md",
  "note": "人工补充已上线版本依据，需优化检索",
  "closed": false
}
```

- id、date、work、activity、mode、result 必填。activity 必须是流程中的节点 ID。feature 可为空。tasks 收集同一作业的多次尝试和子任务，一个 Task 也可被不同节点引用。
- 同一 work 与 activity 只能登记一次。独立批次在 work 后加批次号。mode 可选未知、人工、人机协同、全自主。人工的 tasks 为空，后两种至少有一个 Task ID。result 可选待验收、通过、未通过。
- actual 是实际消费的资产 ID 数组。snapshot 记录执行时版本，trace 填脱敏摘要和交付物引用。历史未提供的版本不会按当前版本推断。note 是偏差与措施，closed 是是否完成纠正。
- 自主完成率为全自主且验收通过的作业数除以全部登记作业数，含人工、未知和待验收。零记录显示横线。人机协同、未通过或有备注的记录在 closed 为 false 时进入待纠正清单。
- 此文件与页面中旧版「导入记录」模板的字段不同。请使用「打开工程」读取。当前不连接 Remote MCP，不会自动采集，也不会改写源文件。
