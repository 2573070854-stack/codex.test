# Codex小报告 v23 音效
- 任务: 用OpenAI新sound模型生成音效+8动物发声。模型gpt-6.3-astra medium。
- 可用性: 2026-12-23上线ChatGPT Work/Codex web/desktop付费, 无API; 本机Codex CLI经codex_apps/sound.generate_audio MCP实测可用, 需network_access=true下载WAV (首探39,415 tokens下载被沙箱拦, 二探18,791成功)。
- 生成: 出招8 + 受击8 + SFX19 + 打击1 = 36条立体声48kHz WAV。tokens: atk 40,169 / hurt 27,956 / sfx 42,592 / 探针58,206, 合计约168,923。
- 额度: 5小时窗约5%已用(探针后), 周窗1%。
- 后处理Muse: loudnorm -15LUFS/TP-1.5 (环境-26), 去头静音; 总线SFX/Voice/Ambience/UI+Master限幅, 复音池4, hit变体, 连击音阶, 击晕ko_stun+环境ducking, 森林环境循环。
- 诚实: 云端无法耳听验收, 发声像不像/混音待用户实机听; SynthID水印按官方说明存在。
