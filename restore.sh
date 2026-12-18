#!/bin/sh
# TCL TV debloat — restore everything
# Usage: ./restore.sh <TV_IP>
set -e
IP="${1:?usage: restore.sh <TV_IP>}"
adb connect "$IP:5555"
S="adb -s $IP:5555 shell"

echo "== Re-enabling =="
$S pm enable com.tcl.TFDS.service  # 工厂服务
$S pm enable com.tcl.bi  # 数据统计(BI)
$S pm enable com.tcl.browser  # TCL浏览器
$S pm enable com.tcl.healthinfo  # 健康信息
$S pm enable com.tcl.recognize.service  # 台标识别服务
$S pm enable com.tcl.tclmusic  # TCL音乐
$S pm enable com.tcl.tvweishi  # 电视卫士
$S pm enable com.tcl.usagestats  # 使用统计
$S pm enable com.tcl.usercenter  # 用户中心
$S pm enable com.tcl.versionUpdateApp  # 系统更新
$S pm enable com.tcl.vod  # TCL视频点播
$S pm enable com.tcl.wholenetsearch  # 全网搜索
$S pm enable com.tcl.xian.StartandroidService  # 设备认证服务

echo "== Reinstalling existing =="
$S cmd package install-existing com.sohu.inputmethod.sogou.tv  # 搜狗输入法TV版
$S cmd package install-existing com.tcl.appmarket2  # TCL应用商店
$S cmd package install-existing com.tcl.appreciate.art  # 艺术欣赏
$S cmd package install-existing com.tcl.bootadservice  # 开机广告服务
$S cmd package install-existing com.tcl.c2dm.client  # 消息推送服务
$S cmd package install-existing com.tcl.common.weather  # 天气预报
$S cmd package install-existing com.tcl.convergehome  # 智能家居
$S cmd package install-existing com.tcl.ffeducation  # 教育频道
$S cmd package install-existing com.tcl.ffkaraoke  # K歌
$S cmd package install-existing com.tcl.gamecenter  # 游戏中心
$S cmd package install-existing com.tcl.imageplayer  # 图片播放器
$S cmd package install-existing com.tcl.miracast  # Miracast投屏
$S cmd package install-existing com.tcl.playskill  # 玩法技巧
$S cmd package install-existing com.tcl.tliveplay  # TCL直播
$S cmd package install-existing com.tcl.tshop  # TCL商城
$S cmd package install-existing com.tcl.tvhealthcheck  # 电视健康检查
$S cmd package install-existing com.tcl.walleve  # 语音助手(讯飞)
$S cmd package install-existing com.tcl.weixin  # 微信TV版

echo "Done."
