# 🏠 智能宿舍控制系统（HarmonyOS ArkTS）
## 📖 项目介绍
本项目是移动应用开发基础期末个人大作业，基于HarmonyOS ArkTS开发宿舍智能家居控制APP，模拟物联网宿舍设备管理，支持设备手动控制、自动控制规则、操作日志记录。

## ✨ 功能说明
1. 总览页：展示温湿度、光照环境数据，6种智能设备卡片
2. 设备详情控制
- 灯光：亮度调节
- 空调：电源开关、制冷/制热/送风模式、温度调节
- 风扇：档位调节
- 插座：开关控制
- 窗帘：开合度调节
- 加湿器：目标湿度设置
3. 自动控制：自动规则开关，满足环境条件自动控制设备
4. 日志页面：全部操作自动记录，附带时间信息

## 💻 开发环境
- DevEco Studio 5.0.5
- HarmonyOS NEXT、ArkTS
- API 12

## 📸 运行截图
![首页截图（环境与设备）](screenshot/index.png)
![首页截图（完整设备列表）](screenshot/index2.png)
![空调控制页](screenshot/ac.png)
![日志页面](screenshot/log.png)
![自动控制页面](screenshot/auto.png)

## ▶️ 运行方式
1. 克隆仓库
```bash
git clone https://github.com/zwj4782/DormSmartHome.git
```
2. 用 DevEco Studio 打开项目根目录，等待依赖同步完成
3. 启动模拟器或连接真机，点击运行即可

## 🎬 演示录屏
完整操作演示录屏：[video/demo.mp4](video/demo.mp4)
