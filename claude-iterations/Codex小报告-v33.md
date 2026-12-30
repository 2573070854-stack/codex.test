# Codex 小报告 v33（2026-12-30）

- 任务：只做猴马奇锚点（施工单 `~/workspace/proactivity/v33猴锚点施工单-2026-12-30.md`），不批量其余七只。隔离副本 `v33codex/` 只改 main.gd + start_menu.gd，Muse 审查合并并补臂长/机位修正。
- 模型：gpt-6.3-astra，验活 medium 回复「1」3,226 tokens；施工 xhigh 244,092 tokens。合计约 247,318 tokens。剩余额度 Codex 未自报，不编造。
- 施工：猴去 v30/v31 叠加层 14 件（第二顶扁贝雷/颊毛球/尾尖黑球/颈环/肩球/胸球/尾簇球），head_pivot 缩放 1.08→1.0、model 1.68→1.74；贝雷四件入 beret_pivot 倾斜 -0.12rad、帽体放大 1.10/1.18、帽蒂 1.5 倍；眼高光 1.35 倍、瞳孔 1.06 倍、奶油脸宽 1.04 倍；颈/肩/髋/前臂/尾根 20 件 v33 毛簇替代大椭球；选角图标猴重画（暖棕大圆耳+奶油心形脸+大眼高光+倾斜贝雷+帽蒂）；新增 --anchor=front|side|face|silhouette 截图钩子与 PROBE_V33 运行时量测。
- Muse 补修：GLB 臂链实测仅 54.6%（与规格 68% 差一截），肩上提/肘下移/上臂前臂拉长/手下移+垂落外张 0.46rad，量测改垂落姿态；侧面锚点机位修正（原机位拍成正面）；锚点模式关 Trail3D 白 streak。
- 量测实测（probe 打印，非
常量）：total_h=1.893 head_ratio=0.365 arm_ratio=0.645 fingertip_y=-0.015 ear_ratio=0.157 eye_ratio=0.111 beret_ratio=0.398 beret_tilt=0.12 tail_y=0.531 tail_z=0.746 v33_parts=20 legacy=0，v33_ok=true。
- 验证：probe 八只全部 PASS（headless）；回归 CD 常显/V 视角 cam_mode=1/猫头鹰真飞 owl_peak=2.42 flight_t=2.5 invuln75帧/完美闪避 perfect=1 counter_hits=2 均在。截图 preview/v33_menu.png、v33_anchor_front/face/side/silhouette.png（gl_compatibility 软件渲染，非 Forward+ 实机）。
- 诚实：猴脸/帽/长臂/螺旋尾/图标同脸成立，但毛发仍是贴图+毛簇非 shell fur，侧面脸盘偏平，贝雷帽蒂正面不明显，其余七只未动（图标仍蛋形模板）。未实机。自评约 75/100（v32 约 74，猴锚点 +1），不报 90；过门与否等用户看并排图点头，再批量七只（v34）。
