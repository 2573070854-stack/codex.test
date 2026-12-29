# Codex小报告 v28（2026-12-29，修压字/VS挡本体+本体优化，6.3最大）

- A单 gpt-6.3-astra xhigh（start_menu.gd）：104,262 tokens。删中央 FocusInfoCard(456,276,368x224)，VS小徽章，双方属性卡沉底部两角(32/896,568,352x108)同屏，游标P1/P2标签入卡内pill，大字名72→64pt，标题/副标题同行拉开。
- B单 gpt-6.3-astra xhigh（main.gd本体）：161,416 tokens。统一输入缓冲0.12s、身体分离阻尼、镜头死区/间距映射/KO不追飞人、AI防贴脸与击晕拉开、伤害数字上限48（low_fx减半）、重开状态回收增强、开打0.25s防误触。BALANCE伤害/CD/移速/血量/击晕阈值/钝帧数值未改。
- 同期另一路 v28 Codex xhigh 233,879 tokens（main.gd+start_menu.gd）：双侧技能CD HUD常显+就绪闪光、八角色被动/普攻差异、猴地面双拳下砸不翻转、轮廓毛簇、root/visual地面Y钳制+PROBE_V28_GND、VS徽章移顶部空白区、选角卡显示被动/普攻/技能。
- Muse合并修：底部属性卡三围改三列（原10px行距+stylebox边距把条撑高互相压字，截图实证后修）、VS徽章y76→64避开八格顶(104)、长技能文案两行容纳不裁切。
- 三子智能体：design/v28设计规格.md、engineering/v28工程盘点.md、review/v28验收锚点.md。
- 验证：probe八动物全部PASS（PROBE_V28+PROBE_V28_GND ground_ok=true全绿；刺猬首跑FAIL复跑PASS）；菜单截图 preview/v28_menu.png（gl_compatibility软件渲染，非Forward+实机）实看：VS在顶部、左右本体全露、无压字；战斗截图软件渲染超时未出，如实说明。未实机。
- 额度：本轮三单合计约499,557 tokens；5h窗在v27撞限后20:48重置，本轮未再撞限（无rate limit报错），剩余百分比Codex未自报，不编造。
