# 鐗堟湰杩唬宸ヤ綔娴?
姣忔寮€濮嬩慨鏀瑰墠鍏堢‘璁ゅ綋鍓嶇増鏈細

```powershell
& 'C:\Program Files\Git\cmd\git.exe' status
& 'C:\Program Files\Git\cmd\git.exe' log --oneline -5
```

瀹屾垚涓€杞慨鏀瑰悗鎸変互涓嬮『搴忓鐞嗭細

1. 杩愯 Godot headless 楠岃瘉鎴栧搴旂殑妯″瀷瀵煎嚭楠岃瘉銆?2. 鍦?`CHANGELOG.md` 澧炲姞鏂扮増鏈钀姐€?3. 鐢ㄦ竻鏅扮殑鎻愪氦淇℃伅鎻愪氦鏂囦欢銆?4. 鍒涘缓鐗堟湰 tag銆?5. 妫€鏌ュ伐浣滃尯鏄惁骞插噣銆?
鎺ㄨ崘鎻愪氦鏍煎紡锛?
- `feat:` 鏂板姛鑳?- `art:` 妯″瀷銆佽创鍥俱€佸姩鐢诲拰鍦烘櫙璧勪骇
- `fix:` 闂淇
- `docs:` 鏂囨。鏇存柊
- `chore:` 宸ュ叿鍜屽伐绋嬮厤缃?
绀轰緥锛?
```powershell
& 'C:\Program Files\Git\cmd\git.exe' add .
& 'C:\Program Files\Git\cmd\git.exe' commit -m "feat: add monkey punch feedback"
& 'C:\Program Files\Git\cmd\git.exe' tag -a v0.1.1 -m "v0.1.1 monkey punch feedback"
```

涓嶈鎶?`godot/`銆乣sculta/`銆佸畨瑁呭寘鍜?Godot 鑷姩鐢熸垚鐨?`.godot/` 鐩綍鎻愪氦杩涗粨搴撱€傚ぇ鍨嬫ā鍨嬨€佸姩鐢诲拰闊抽璧勬簮鎺ュ叆鍚庡簲鍚敤 Git LFS銆?

