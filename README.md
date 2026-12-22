# TCL TV Debloat — TCL 电视精简清单

> Recorded from a real TCL TV (`ak30a5`, Android 9, build `PPR1.180610.011.20220920`) on 2026-12-18 via ADB (read-only export).
> 记录自一台真实 TCL 电视（`ak30a5`，Android 9，构建 `PPR1.180610.011.20220920`），2026-12-18 通过 ADB 只读导出。

This is the exact set of stock apps already disabled / removed (for user 0) on that TV: **13 disabled + 18 removed = 31 packages**. Nothing was changed during export.
这是该电视上已经禁用/隔离卸载（user 0）的原厂程序全集：**禁用 13 个 + 隔离卸载 18 个 = 31 个**。导出过程未改动电视任何状态。

⚠️ = function inferred from package name / APK path, not confirmed. 功能由包名/APK 路径推断，未完全确认。

## Disabled （已禁用，`pm disable-user`)
Restore: `adb shell pm enable <package>` · 恢复：`adb shell pm enable <包名>`

| Package 包名 | Name 名称 | Function 功能 | Status 状态 | Restore 恢复命令 |
|---|---|---|---|---|
| `com.tcl.TFDS.service` | 工厂服务 / Factory Service ⚠️ | 工厂测试/售后诊断服务 / Factory test / service diagnostics | disabled 已禁用 | `adb shell pm enable com.tcl.TFDS.service` |
| `com.tcl.bi` | 数据统计(BI) / BI Analytics ⚠️ | 用户行为数据采集上报 / Usage analytics collection & reporting | disabled 已禁用 | `adb shell pm enable com.tcl.bi` |
| `com.tcl.browser` | TCL浏览器 / TCL Browser | 内置网页浏览器 / Built-in web browser | disabled 已禁用 | `adb shell pm enable com.tcl.browser` |
| `com.tcl.healthinfo` | 健康信息 / Health Info ⚠️ | 健康/护眼信息展示 / Health / eye-care info | disabled 已禁用 | `adb shell pm enable com.tcl.healthinfo` |
| `com.tcl.recognize.service` | 台标识别服务 / TV Logo Recognition ⚠️ | 识别电视台台标(内容识别) / Channel logo / content recognition | disabled 已禁用 | `adb shell pm enable com.tcl.recognize.service` |
| `com.tcl.tclmusic` | TCL音乐 / TCL Music | 内置音乐播放/推荐 / Built-in music app | disabled 已禁用 | `adb shell pm enable com.tcl.tclmusic` |
| `com.tcl.tvweishi` | 电视卫士 / TV Guardian | 清理加速/安全防护 / Cleaner / security guard | disabled 已禁用 | `adb shell pm enable com.tcl.tvweishi` |
| `com.tcl.usagestats` | 使用统计 / Usage Stats | 应用使用情况统计上报 / App usage statistics reporting | disabled 已禁用 | `adb shell pm enable com.tcl.usagestats` |
| `com.tcl.usercenter` | 用户中心 / User Center | TCL账号登录/会员中心 / TCL account / membership center | disabled 已禁用 | `adb shell pm enable com.tcl.usercenter` |
| `com.tcl.versionUpdateApp` | 系统更新 / System Update | OTA系统升级检查 / OTA firmware update checker | disabled 已禁用 | `adb shell pm enable com.tcl.versionUpdateApp` |
| `com.tcl.vod` | TCL视频点播 / TCL VOD | 影视点播/内容推荐 / Video on demand / content recommendation | disabled 已禁用 | `adb shell pm enable com.tcl.vod` |
| `com.tcl.wholenetsearch` | 全网搜索 / Whole-Net Search | 跨应用影视搜索 / Cross-app content search | disabled 已禁用 | `adb shell pm enable com.tcl.wholenetsearch` |
| `com.tcl.xian.StartandroidService` | 设备认证服务 / Device Authentication ⚠️ | 设备认证/激活校验 / Device authentication / activation | disabled 已禁用 | `adb shell pm enable com.tcl.xian.StartandroidService` |

## Removed for user 0 （隔离卸载，`pm uninstall --user 0`)
Restore: `adb shell cmd package install-existing <package>` · 恢复：`adb shell cmd package install-existing <包名>`

| Package 包名 | Name 名称 | Function 功能 | Status 状态 | Restore 恢复命令 |
|---|---|---|---|---|
| `com.sohu.inputmethod.sogou.tv` | 搜狗输入法TV版 / Sogou Input TV | 电视版中文输入法 / Chinese TV input method | removed 已隔离 | `adb shell cmd package install-existing com.sohu.inputmethod.sogou.tv` |
| `com.tcl.appmarket2` | TCL应用商店 / TCL App Store | 应用商店/推荐安装 / App store / promoted installs | removed 已隔离 | `adb shell cmd package install-existing com.tcl.appmarket2` |
| `com.tcl.appreciate.art` | 艺术欣赏 / Art Appreciation ⚠️ | 名画/艺术壁纸欣赏 / Art / painting appreciation | removed 已隔离 | `adb shell cmd package install-existing com.tcl.appreciate.art` |
| `com.tcl.bootadservice` | 开机广告服务 / Boot Ad Service | 开机广告/广告投放 / Boot ads / ad delivery | removed 已隔离 | `adb shell cmd package install-existing com.tcl.bootadservice` |
| `com.tcl.c2dm.client` | 消息推送服务 / Messenger/Push Service ⚠️ | 云消息推送通道 / Cloud push messaging channel | removed 已隔离 | `adb shell cmd package install-existing com.tcl.c2dm.client` |
| `com.tcl.common.weather` | 天气预报 / Weather Forecast | 桌面天气组件 / Weather widget/forecast | removed 已隔离 | `adb shell cmd package install-existing com.tcl.common.weather` |
| `com.tcl.convergehome` | 智能家居 / TV Smart Home | 智能家居控制中心 / Smart home control hub | removed 已隔离 | `adb shell cmd package install-existing com.tcl.convergehome` |
| `com.tcl.ffeducation` | 教育频道 / FF Education | 少儿/教育内容 / Education content | removed 已隔离 | `adb shell cmd package install-existing com.tcl.ffeducation` |
| `com.tcl.ffkaraoke` | K歌 / FF Karaoke | 家庭K歌应用 / Karaoke app | removed 已隔离 | `adb shell cmd package install-existing com.tcl.ffkaraoke` |
| `com.tcl.gamecenter` | 游戏中心 / Game Center | 游戏商店/推荐 / Game store / recommendations | removed 已隔离 | `adb shell cmd package install-existing com.tcl.gamecenter` |
| `com.tcl.imageplayer` | 图片播放器 / Picture Player | 本地图片浏览 / Local picture viewer | removed 已隔离 | `adb shell cmd package install-existing com.tcl.imageplayer` |
| `com.tcl.miracast` | Miracast投屏 / Miracast | 无线投屏接收 / Wireless display receiver | removed 已隔离 | `adb shell cmd package install-existing com.tcl.miracast` |
| `com.tcl.playskill` | 玩法技巧 / Play Skill ⚠️ | 功能玩法介绍/教程 / Feature tips / tutorials | removed 已隔离 | `adb shell cmd package install-existing com.tcl.playskill` |
| `com.tcl.tliveplay` | TCL直播 / T Live Play | 电视直播/轮播频道 / Live TV / carousel channels | removed 已隔离 | `adb shell cmd package install-existing com.tcl.tliveplay` |
| `com.tcl.tshop` | TCL商城 / T Shop | 电视购物商城 / TV shopping store | removed 已隔离 | `adb shell cmd package install-existing com.tcl.tshop` |
| `com.tcl.tvhealthcheck` | 电视健康检查 / TV Health Check ⚠️ | 硬件自检/健康检测 / Hardware self-check | removed 已隔离 | `adb shell cmd package install-existing com.tcl.tvhealthcheck` |
| `com.tcl.walleve` | 语音助手(讯飞) / Voice Assistant (iFlytek) ⚠️ | 语音控制/智能语音 / Voice control assistant | removed 已隔离 | `adb shell cmd package install-existing com.tcl.walleve` |
| `com.tcl.weixin` | 微信TV版 / WeChat TV | 微信电视版(扫码/相册) / WeChat for TV | removed 已隔离 | `adb shell cmd package install-existing com.tcl.weixin` |

## Usage 使用方法

```bash
# 1. Enable ADB debugging on the TV (developer options / network debugging)
#    电视开启 ADB 调试（开发者选项 / 网络调试）
adb connect <TV_IP>:5555

# 2. Apply this debloat set / 应用精简
./debloat.sh <TV_IP>

# 3. Undo everything / 全部恢复
./restore.sh <TV_IP>
```

## Notes 说明

- No root needed; all changes are per-user and fully reversible. 无需 root，全部按用户隔离，可完全恢复。
- `pm uninstall --user 0` does not delete the APK from `/product`; `install-existing` brings it back. 隔离卸载不删 `/product` 里的 APK，可随时装回。
- Disabling `versionUpdateApp` stops OTA checks; re-enable before updating firmware. 禁用系统更新后不再检查 OTA，升级前请先恢复。
- Disabling `xian.StartandroidService` (device auth) / `TFDS.service` (factory) is ⚠️ inferred; if activation/service issues appear, restore those first. 设备认证/工厂服务功能为推断，如出现激活或售后问题优先恢复这两项。
- Other TCL models/firmware may differ; verify package names before applying. 其他型号/固件包名可能不同，应用前请核对。

## Raw data 原始数据

`data/raw.txt` — full `pm list packages` export (disabled / all incl. removed / current / system / third-party).
`data/raw.txt` — 完整包列表导出（禁用/全部含已卸载/当前/系统/第三方）。

## License

MIT

---

作者 / Author: [Eirco518](https://github.com/Eirco518) · X: [@EircosaiboAI](https://x.com/EircosaiboAI)
