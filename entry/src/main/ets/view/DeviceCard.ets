import { Device, DeviceType } from '../model/Device'

@Component
export struct DeviceCard {
  @ObjectLink device: Device
  cardClick: (id: string) => void = () => {}

  getDeviceEmoji(type: DeviceType): string {
    switch (type) {
      case DeviceType.LIGHT: return '💡'
      case DeviceType.AC: return '❄️'
      case DeviceType.FAN: return '🌀'
      case DeviceType.SOCKET: return '🔌'
      case DeviceType.CURTAIN: return '🪟'
      case DeviceType.HUMIDIFIER: return '💨'
      default: return '📦'
    }
  }

  getStatusText(device: Device): string {
    switch (device.type) {
      case DeviceType.LIGHT:
        return device.value > 0 ? `亮度 ${device.value}%` : '已关闭'
      case DeviceType.AC:
        return device.power ? `${device.mode} · ${device.value}℃` : '已关闭'
      case DeviceType.FAN:
        return device.value > 0 ? `档位 ${device.value}` : '已关闭'
      case DeviceType.SOCKET:
        return device.power ? '开启' : '关闭'
      case DeviceType.CURTAIN:
        return `开合度 ${device.value}%`
      case DeviceType.HUMIDIFIER:
        return `目标湿度 ${device.value}%`
      default:
        return `当前值：${device.value}`
    }
  }

  build() {
    Row() {
      Text(this.getDeviceEmoji(this.device.type))
        .fontSize(50)
        .margin({ right: 20 })
      Column() {
        Text(this.device.name)
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
        Text(this.getStatusText(this.device))
          .fontSize(16)
          .fontColor('#666666')
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
    }
    .width('90%')
    .padding(20)
    .backgroundColor('#ffffff')
    .borderRadius(12)
    .onClick(() => this.cardClick(this.device.id))
  }
}
