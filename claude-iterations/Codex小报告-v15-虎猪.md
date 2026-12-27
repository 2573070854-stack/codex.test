# Codex 小报告 v15 虎猪融合重建（2026-12-27）

## 任务
- 虎（Muse 自做）：头身比/降饱和/条纹顺体/胡须细弯/爪收/球窝。
- 猪（派 Codex）：眼睛可见/耳内凹/腿融合球窝。只改 `assets/boar/gen_boar.py`，保留部件名与枢轴，不跨关节融合，不用 Blender，不运行 repo。

## Codex 派工
- 模型：gpt-6.3-astra，medium effort（`codex exec --skip-git-repo-check -m gpt-6.3-astra -c model_reasoning_effort="medium" --sandbox workspace-write ... </dev/null`）。
- 第一次派工因 trusted directory 检查失败（EXIT=1，未消耗实质额度），加 `--skip-git-repo-check` 后成功。
- 过程：约 3.4 分钟，tokens used 62,512（Codex 自报）。剩余配额：本次未查询 rate_limits，不明（不猜）。
- 结果：gen_boar.py 改动经 Muse diff 审查通过（眼 r1.55->2.3 外移前移、眉 r2.1->1.15 上抬、眉骨横梁上抬压扁、眼皮变薄、ear smooth_cut 凹窝+内耳沉入降饱和、shin 球头深插+leg 收口球、hoof_mud 改 knee pivot 渐变泥袜、hoof 顶球窝）；74 部件全部 WT=ok。未改猴/虎，未渲染（渲染由 Muse 补）。

## Muse 自做（虎）
- 头组全部部件在 part() 内绕颈枢轴统一缩放 (0.84,0.88,0.84)，_expr/眼皮自身 pivot 同步变换；部件名/枢轴不变。
- 降饱和：gen 调色板 FUR 线性色 (0.820,0.235,0.020)->(0.600,0.280,0.095) 等；游戏贴图 textures/fur_tiger.png PIL 降饱和 32%（均值 203,133,61 -> 178,132,85），gen_textures_v6.py 虎色板同步。
- 条纹顺体：体侧/背/额/颊纹改薄沉入体表，删额头尖锥贴片，腿环纹管径 0.95->0.55 沉入腿面，尾环收细。
- 胡须：4 根直管 -> 3 根 5 点垂弧细管 r0.07；眉 r0.80->0.52 五点弧。
- 爪收：前掌 r10->7.8、后掌 8.6->7.0、趾距 ±6->±4.8、前爪长 9->6.5；腿收细，shin 球头深插 leg、paw 球窝套腕；ear smooth_cut 凹窝+内耳沉入。
- 材质修复（猪眼）：scripts/main.gd 与 tools/model_preview.gd 的 assign_boar 材质分支中 eye_ 原与 pupil 同染黑，改为暖白眼白（手术式两处，未碰猴分支）。

## 验证
- 重新生成 tiger.glb（86 部件）/ boar.glb（74 部件），sculta strict 全部 WT=ok NM=0；部件名与 v14 零增删（part() 调用 diff 为空）。
- Godot 4.8 headless --import 成功；probe：--player=tiger PASS（shoulder 177°/elbow 100.6°）、--player=boar PASS（head 80.1°），均 joint/skill/scale/jump/v10 全 true。
- 预览：preview/v15_tiger_{front,right,iso}.png、preview/v15_boar_{front,right,iso}.png（sculta 中性渲染，与 v14 同口径）。
- 面数：虎约 13.2 万 tris、猪约 12.0 万 tris（v14 smooth_add+decimate6000 的既有量级，本轮未做减面优化）。
