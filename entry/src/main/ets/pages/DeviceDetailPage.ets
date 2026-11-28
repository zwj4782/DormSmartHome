import router from '@ohos.router'
import { Device, DeviceType } from '../model/Device'
import { DeviceService } from '../service/DeviceService'
import { LogService } from '../service/LogService'
import { SceneService } from '../service/SceneService'
import { StorageService } from '../service/StorageService'

interface RouteParams {
  deviceId: string
}

@Entry
@Component
struct DeviceDetailPage {
  @State device: Device | null = null
  @State tempValue: number = 0
  @State acSwitch: boolean = false
  @State acMode: string = "制冷"

  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (!params?.deviceId) {
      return
    }
    const res = DeviceService.getDeviceById(params.deviceId)
    if (res) {
      this.device = res
      this.tempValue = res.value
      this.acSwitch = res.power
      this.acMode = res.mode
    }
  }

  private buildTip(device: Device): string {
    switch (device.type) {
      case DeviceType.LIGHT:
        return `宿舍灯，亮度：${this.tempValue}%`
      case DeviceType.AC:
        return `空调，状态：${this.acSwitch ? "开启" : "关闭"}，模式：${this.acMode}，温度：${this.tempValue}℃`
      case DeviceType.FAN:
        return `风扇，档位：${this.tempValue}`
      case DeviceType.SOCKET:
        return `插座，状态：${this.tempValue === 1 ? "开启" : "关闭"}`
      case DeviceType.CURTAIN:
        return `窗帘，开合度：${this.tempValue}%`
      case DeviceType.HUMIDIFIER:
        return `加湿器，目标湿度：${this.tempValue}%`
      default:
        return `${device.name}，数值：${this.tempValue}`
    }
  }

  saveAndBack() {
    if (!this.device) {
      return
    }
    // 写回设备状态：按设备类型分别处理开关与模式
    this.device.value = this.tempValue
    switch (this.device.type) {
      case DeviceType.AC:
        this.device.power = this.acSwitch
        this.device.mode = this.acMode
        break
      case DeviceType.SOCKET:
        this.device.power = this.tempValue === 1
        break
      case DeviceType.LIGHT:
      case DeviceType.FAN:
        this.device.power = this.tempValue > 0
        break
      default:
        break
    }
    // 手动操作后写入短暂时锁定期，期间自动规则不覆盖
    this.device.manualLockTs = Date.now() + 30 * 1000
    DeviceService.saveDevice(this.device)

    LogService.addLog(`手动控制：${this.buildTip(this.device)}`)
    // 持久化到本地
    StorageService.saveAll(
      DeviceService.getDeviceList(),
      SceneService.getRuleList(),
      LogService.logList
    )
    router.back()
  }

  build() {
    Column({ space: 30 }) {
      if (this.device) {
        Text(this.device.name)
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
        Divider()

        if (this.device.type === DeviceType.LIGHT) {
          Text(`亮度：${this.tempValue}%`)
            .fontSize(20)
          Slider({ min: 0, max: 100, value: this.tempValue })
            .onChange((val: number) => { this.tempValue = Math.round(val) })
        } else if (this.device.type === DeviceType.AC) {
          Row() {
            Text("空调开关")
              .fontSize(18)
            Toggle({ type: ToggleType.Switch, isOn: this.acSwitch })
              .onChange((isOn: boolean) => { this.acSwitch = isOn })
          }
          .width('85%')
          .justifyContent(FlexAlign.SpaceBetween)

          Row() {
            Button("制冷")
              .width('30%')
              .backgroundColor(this.acMode === "制冷" ? "#4096ff" : "#cccccc")
              .onClick(() => this.acMode = "制冷")
            Button("制热")
              .width('30%')
              .backgroundColor(this.acMode === "制热" ? "#ff4d4f" : "#cccccc")
              .onClick(() => this.acMode = "制热")
            Button("送风")
              .width('30%')
              .backgroundColor(this.acMode === "送风" ? "#52c41a" : "#cccccc")
              .onClick(() => this.acMode = "送风")
          }

          Text(`设定温度：${this.tempValue} ℃`)
            .fontSize(20)
          Slider({ min: 16, max: 30, value: this.tempValue })
            .onChange((val: number) => { this.tempValue = Math.round(val) })
        } else if (this.device.type === DeviceType.FAN) {
          Text(`风扇档位：${this.tempValue}`)
            .fontSize(20)
          Slider({ min: 0, max: 3, value: this.tempValue, step: 1 })
            .onChange((val: number) => { this.tempValue = Math.round(val) })
        } else if (this.device.type === DeviceType.SOCKET) {
          Toggle({ type: ToggleType.Switch, isOn: this.tempValue === 1 })
            .onChange((isOn: boolean) => { this.tempValue = isOn ? 1 : 0 })
        } else if (this.device.type === DeviceType.CURTAIN) {
          Text(`窗帘开合度：${this.tempValue}%`)
            .fontSize(20)
          Slider({ min: 0, max: 100, value: this.tempValue })
            .onChange((val: number) => { this.tempValue = Math.round(val) })
        } else if (this.device.type === DeviceType.HUMIDIFIER) {
          Text(`目标湿度：${this.tempValue}%`)
            .fontSize(20)
          Slider({ min: 20, max: 80, value: this.tempValue })
            .onChange((val: number) => { this.tempValue = Math.round(val) })
        }

        Button("保存设置")
          .width('80%')
          .onClick(() => this.saveAndBack())
        Button("直接返回")
          .width('80%')
          .backgroundColor('#888888')
          .onClick(() => router.back())
      } else {
        Text("设备加载失败")
      }
    }
    .width('100%')
    .height('100%')
    .padding(24)
  }
}
