# Ultimate Menu Enhanced — 翻译审查记录

## 上游基线

- 上游仓库：[UltimateMenu/UltimateMenu](https://github.com/UltimateMenu/UltimateMenu)
- 上游文件：`YimMenu/Ultimate_Menu_Enhanced.lua`
- 上游基线 Blob：`8d8a39a7ec3d04a83f4683cefaf0c5c6ca8c44e4`
- 上游许可证：GNU GPL-3.0（许可证原文已复制到本目录 `LICENSE`）

## 处理范围

译本通过显示层映射本地化菜单标题、按钮标签、输入标签、组合框选项、通知和帮助文本。Page 的内部路径与命令 ID 不翻译；映射仅作用于显示字符串。动态选项列表使用临时复制数组来翻译显示项，不修改来源表。

## 已执行的静态检查

- 已重新读取 GitHub 分支上的完整文件，文件长度与本次写入内容一致。
- 生成阶段对 Lua 字符串、注释和括号/花括号/方括号执行了基础词法平衡检查，结果通过。
- 已抽查菜单构造、Page 命令注册、ImGui 绘制、组合框、通知和 Credits 区域。
- 已确认关键内部常量仍保留原值：`FMg = 262145`、`TRANSACTION_ERROR_GLOBAL_1 = 4516981`、`GUN_VAN_LOCATION_GLOBAL = 2655290`。
- 已确认 `MPX()`、`Page:Feature` 等核心函数定义存在。
- 已将翻译字典改为局部变量，避免把 `UI_TRANSLATIONS` 暴露到全局环境。
- 保留隐藏 ImGui 标签后缀（例如 `##Cayo`），防止控件 ID 改变。

## 尚未完成的验证 / 限制

- 当前环境没有可用的 `lua`、`luac` 或 `luajit` 可执行文件，也没有安装 Lua parser；因此未完成官方解释器语法编译或 YimMenuV2 游戏内运行测试。
- 部分日志、上游专有名称、武器/载具型号、统计键和游戏内部字符串有意保持英文；这类内容不应一律翻译。
- 对游戏成就、任务名称和术语的译法属于本项目本地化用语，并非 Rockstar 官方简体中文译名保证。
- 本次检查是静态审阅，不构成对脚本功能安全性、在线服务条款合规性或游戏版本偏移兼容性的保证。

## 使用建议

先备份原脚本，在非公开测试环境检查菜单显示与功能调用。若 YimMenuV2 或 GTA 更新导致上游脚本变化，应重新对照上游版本后再合并翻译。
