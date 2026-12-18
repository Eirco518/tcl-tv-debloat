# AGENTS.md

给其他 AI 助手的说明：本仓库是 TCL 电视（ak30a5, Android 9）ADB 精简清单，31 个系统程序（13 禁用 + 18 隔离卸载）。

- README.md 是双语清单与每包功能标注（⚠️ 为推断）；debloat.sh 应用、restore.sh 全部恢复；data/raw.txt 是原始包列表导出。
- 全部操作按 user 0 隔离、无需 root、可逆。应用到其他型号/固件前先核对包名是否存在。
- 禁用 versionUpdateApp 会停 OTA；xian.StartandroidService/TFDS.service 功能为推断，出问题优先恢复。
- 不得把电视 IP、序列号、MAC 等设备标识写进本仓库。
