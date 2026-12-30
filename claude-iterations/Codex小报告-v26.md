# Codex小报告 v26（2026-12-29，街机选角阅览+画面6.3最高）
- 两单 gpt-6.3-astra xhigh 最大推理，隔离副本编辑、Muse合并审查：
  - 选角屏重写 start_menu.gd：111,974 tokens（首单沙箱只读被终止重跑workspace-write）。
  - 画面 build_environment/材质助手：217,135 tokens。
- 合计 329,109 tokens。Muse修bug：ssao_direct_light_affect不存在→ssao_light_affect（曾致build_environment中断相机未建）、游标P1/P2标签压标题移入格内、preview_changed接线实时换全身角色、选角隐藏HUD。
- 验证：probe八动物PASS（猫头鹰复跑PASS），菜单截图v26_menu.png。未实机Forward+/手感。
