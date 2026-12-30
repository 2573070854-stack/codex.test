# Codex 小报告 v30

- 任务：隔离副本 `v30codex/scripts/`（main.gd + start_menu.gd），按 design/v30设计规格 + review/v30验收锚点 + engineering/v30工程盘点，实现留存天梯持久化、结算/选角展示、下一对手排位、八只 v30 建模轮廓层、先手奖励/决胜预告、PROBE_V30。
- 模型：gpt-6.3-astra，reasoning high。验活 1 单 3,222 tokens（回「1」，额度已重置）；施工 1 单 197,841 tokens，exit 0。合计约 201,063 tokens。剩余额度未自报，不编造。
- 过程：Codex 在隔离副本施工，Muse 逐 hunk 审查后合并。合并后首跑 probe 暴露 3 处 GDScript 类型推断 Parse Error（difficulty_base/raw_delta/candidate 数组下标推断），Muse 改显式 int 类型修复；选角档案条与 VS 徽章重叠，Muse 左移修复并截图复验。
- 结果：probe 八动物全部 PASS（PROBE_V30 ladder_roundtrip=true、v30_parts 4–8/只、first_hit=true、v30_ok=true，PROBE_V29 回归全绿）。跨进程存档验证：预置 probe 档 points=85 后新进程读回 rank=林地好手 points=85。截图 preview/v30_menu.png、v30_menu_rabbit_owl.png（gl_compatibility 软件渲染，非 Forward+ 实机）；战斗截图软件渲染超时未出，如实记录。
- 诚实边界：建模为程序化轮廓增量（每只 4–8 件 v30_ 部件），不是 GLB 蒙皮重建；留存天梯已持久化但无真人试玩验证留存效果；未实机。
