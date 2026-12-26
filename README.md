# 森林拳王 Sculta Monkey Demo

这是《森林拳王》的第一版可运行原型。

## 运行

使用项目内的 Godot 4.8：

```powershell
$env:APPDATA=(Join-Path (Get-Location) '.godot_user')
.\godot\Godot_v4.8-stable_win64.exe --path .\demo
```

## 操作

- WASD：移动
- 空格：跳跃
- J / K：左拳、右拳
- R：重新开始

## 资产来源

`demo/monkey.glb` 由项目内的 sculta 0.5.1 通过 `monkey.sculta` 生成。它是由头部、身体、耳朵、眼睛、口鼻、四肢和尾巴组成的卡通猴子模型。

## 当前范围

- 2.5D 森林擂台基础场景
- sculta 卡通猴子模型
- 玩家移动和跳跃
- 左拳、右拳的程序化打击闪光
- 训练假人生命值、受击和击倒
- 基础 UI 操作提示

当前还没有骨骼绑定、角色动画、完整敌人 AI 和最终森林美术。`sculta` 官方资料目前定位为几何建模和格式转换工具，绑定与动画需要后续接入专门工具。

