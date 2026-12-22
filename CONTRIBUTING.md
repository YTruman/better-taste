# Contributing to Better Taste · 参与贡献

Issues and pull requests are welcome in English or Chinese. Please use made-up examples. Never post personal ratings, original media, private notes, credentials, or production databases.

欢迎用中文或英文提交 Issue 和 PR。请使用虚构样例，不要上传真实偏好、素材、私人批注、凭证或生产数据库。

## Report a problem · 报告问题

- Describe the task, the agent or browser you used, and the smallest steps that reproduce the issue. Include what you expected and what happened instead.
- For a saving issue, distinguish what the UI displayed, what was written, and what you could read after reopening. Try this only on test data.
- 请写明任务、Agent 或浏览器、最短复现步骤、预期结果和实际结果。保存问题请区分界面提示、实际写入和重开读回，只用测试数据复现。

## Propose a change · 提交修改

1. Keep the change focused. For a skill change, give one prompt that illustrates the problem and describe how the behavior changes. / 每次只改一个问题。修改技能时，请附一条可复现的用户指令，说明行为前后差异。
2. For UI changes, open `assets/demo.html` locally with `#test` appended to the address. Also try rating, editing a note, reopening and undoing the rating manually, in a clean test profile. This demo does not verify a production backend. / 改动界面时，用独立测试环境打开本地 Demo，在地址末尾加 `#test`，再手动验证打分、批注、重开和取消。Demo 自测不代表后端已通过验收。
3. For schema changes, use a disposable SQLite database. Verify that a positive rating requires an integer from 60 to 99, and that disliked or unrated items have no score. / 改动表结构时，使用临时库验证正向整数分及点踩、未评的空分数约束。
4. Keep `README.md`, `README.EN.md` and their images in sync. Include the checks you ran and any limitations. / 同步更新中英文说明和配图，写清已测与未测范围。
