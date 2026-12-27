# Codex 小报告 v15-猴（2026-12-27，融合重建）

模型：gpt-6.3-astra，reasoning effort high，`codex exec --skip-git-repo-check -s workspace-write --json </dev/null`，单单派工（只许改 assets/monkey/gen_monkey.py）。

## 任务与过程
- 任务：按 Muse 给定的数值规格重写 gen_monkey.py（头38%、眼睛三件、心形脸盘/梨形肚放大+毛簇羽化环、肩肘髋膝球窝遮掩、贝雷帽压扁去蓝、眉细、口鼻前突、正常表情默认、部件内 smooth_add 不跨关节、保留部件名/枢轴），导出 GLB 并自查 bbox。
- 结果：一次完成，61 部件；自查头高占比 39.5%、总高 100.5cm、_expr 停放 0.001、eye_pupil_l/r 新增。耗时约 10.3 分钟。
- Muse 验收后精修（未再派 Codex）：脸盘下沉/口鼻再前突/下巴收短、嘴加宽加粗+人中、眉下移加粗、帽整体下压 1.5cm、羽化环压扁内沉去"铆钉感"、耳内缩小、decimate 面数预算下调（83,750 → 57,568 tris）。

## 消耗（CLI usage）
| input | cached | output | reasoning |
|---:|---:|---:|---:|
| 716,931 | 652,436 | 28,062 | 7,204 |

## 剩余额度（派工后 session rate_limits）
- 5 小时窗：已用 17%，2026-12-28 03:07 CST 重置。
- 周窗：已用 34%，2027-01-03 11:31 CST 重置。
