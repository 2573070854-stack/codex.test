# Codex 小报告 v29

- 任务：只改隔离副本 `v29codex/scripts/main.gd`，按 `design/v29设计规格.md` + `engineering/v29工程盘点.md` 实现难度真生效、猫头鹰真飞、完美闪避子弹时间、跳跃腿踢、猴手垂落/抱架、兔鹰肩臂根治、V 视角平滑、PROBE_V29。
- 模型：gpt-6.3-astra，reasoning xhigh（用户授权最大额度）。
- 过程：Codex 在隔离副本分段打补丁（常量/字段、兔鹰比例、难度表、攻速/伤害倍率、空中腿踢入口与动画、完美闪避真判定、石节点清理），随后撞 usage limit 中止，exit 1，未产出最终简述。Muse 逐 hunk 审查后合并，并补齐 Codex 未完成部分：猫头鹰巡航状态机（grab/takeoff/cruise 2.5s/throw/dive/descend）、AI 难度消费（反应延迟、闪避概率与方向、移速/范围、连段、J→K、惩罚/犯错/跳踢）、猴远垂落近抱架迟滞、兔爪低垂/鹰翼收拢、子弹时间本地倍速子步进、镜头 look 平滑与 KO 回退、MSAA 回 4X、probe v29 断言。
- 结果：probe 八动物全部 PASS（猴首跑完美闪避未触发，查明 probe 站位在敌攻击范围外，修正站位后 PASS；鹰首跑被旧 probe 时间线打断巡航，修正 probe 后 PASS，owl_peak=2.42、invuln_frames=75、flight_t=2.5、counter_hits=2、air_kick_hits=1 八只一致）。
- 消耗：Codex 本单 149,353 tokens 后撞限。报错原文：`You've hit your usage limit ... try again at 5:51 PM`（时区口径与用户所说约两小时重置不一致，以实际再派验证为准）。撞限后未再派 Codex，剩余施工由 Muse 完成。
- 剩余额度：撞限即 5 小时窗已用完（用户派单前报 16% 剩余、周窗 57% 剩余）；周窗剩余未自报，不编造。重置后可再派 Codex 做建模本体/留存系统。
