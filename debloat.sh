#!/bin/sh
# TCL TV debloat — apply disabled+removed set recorded from ak30a5 (Android 9)
# Usage: ./debloat.sh <TV_IP>
set -e
IP="${1:?usage: debloat.sh <TV_IP>}"
adb connect "$IP:5555"
S="adb -s $IP:5555 shell"

echo "== Disabling (pm disable-user) =="
$S pm disable-user --user 0 com.tcl.TFDS.service  # 工厂服务
$S pm disable-user --user 0 com.tcl.bi  # 数据统计(BI)
$S pm disable-user --user 0 com.tcl.browser  # TCL浏览器
$S pm disable-user --user 0 com.tcl.healthinfo  # 健康信息
$S pm disable-user --user 0 com.tcl.recognize.service  # 台标识别服务
$S pm disable-user --user 0 com.tcl.tclmusic  # TCL音乐
$S pm disable-user --user 0 com.tcl.tvweishi  # 电视卫士
$S pm disable-user --user 0 com.tcl.usagestats  # 使用统计
$S pm disable-user --user 0 com.tcl.usercenter  # 用户中心
$S pm disable-user --user 0 com.tcl.versionUpdateApp  # 系统更新
$S pm disable-user --user 0 com.tcl.vod  # TCL视频点播
$S pm disable-user --user 0 com.tcl.wholenetsearch  # 全网搜索
$S pm disable-user --user 0 com.tcl.xian.StartandroidService  # 设备认证服务

echo "== Removing for user 0 (pm uninstall --user 0) =="
$S pm uninstall --user 0 com.sohu.inputmethod.sogou.tv  # 搜狗输入法TV版
$S pm uninstall --user 0 com.tcl.appmarket2  # TCL应用商店
$S pm uninstall --user 0 com.tcl.appreciate.art  # 艺术欣赏
$S pm uninstall --user 0 com.tcl.bootadservice  # 开机广告服务
$S pm uninstall --user 0 com.tcl.c2dm.client  # 消息推送服务
$S pm uninstall --user 0 com.tcl.common.weather  # 天气预报
$S pm uninstall --user 0 com.tcl.convergehome  # 智能家居
$S pm uninstall --user 0 com.tcl.ffeducation  # 教育频道
$S pm uninstall --user 0 com.tcl.ffkaraoke  # K歌
$S pm uninstall --user 0 com.tcl.gamecenter  # 游戏中心
$S pm uninstall --user 0 com.tcl.imageplayer  # 图片播放器
$S pm uninstall --user 0 com.tcl.miracast  # Miracast投屏
$S pm uninstall --user 0 com.tcl.playskill  # 玩法技巧
$S pm uninstall --user 0 com.tcl.tliveplay  # TCL直播
$S pm uninstall --user 0 com.tcl.tshop  # TCL商城
$S pm uninstall --user 0 com.tcl.tvhealthcheck  # 电视健康检查
$S pm uninstall --user 0 com.tcl.walleve  # 语音助手(讯飞)
$S pm uninstall --user 0 com.tcl.weixin  # 微信TV版

echo "Done. Reboot the TV to apply fully."
