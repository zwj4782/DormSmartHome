import { Device, DeviceType } from '../model/Device';

@Component
export struct DeviceCard {
  @ObjectLink device: Device
  cardClick: (id:string) => void = () => {}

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

  build() {
    Row() {
      Text(this.getDeviceEmoji(this.device.type))
        .fontSize(60)
        .margin({ right: 20 })
      Column() {
        Text(this.device.name)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
        Text(`当前值：${this.device.value}`)
          .fontSize(16)
          .fontColor('#666666')
      }
    }
    .width('90%')
    .padding(20)
    .backgroundColor('#ffffff')
    .borderRadius(12)
    .onClick(() => this.cardClick(this.device.id))
  }
}