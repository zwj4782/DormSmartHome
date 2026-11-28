export enum DeviceType {
  LIGHT,
  AC,
  FAN,
  SOCKET,
  CURTAIN,
  HUMIDIFIER
}

@Observed
export class Device {
  id: string
  name: string
  type: DeviceType
  value: number
  // 空调/插座等电源开关状态
  power: boolean
  // 空调模式：制冷 / 制热 / 送风
  mode: string
  // 手动操作锁定时间戳，锁定期内自动规则不允许改写
  manualLockTs: number = 0
  // 运行时临时字段，不参与持久化
  isLoading: boolean = false

  constructor(id: string, name: string, type: DeviceType, value: number,
    power: boolean = false, mode: string = "制冷") {
    this.id = id
    this.name = name
    this.type = type
    this.value = value
    this.power = power
    this.mode = mode
  }

  clone(): Device {
    const d = new Device(this.id, this.name, this.type, this.value, this.power, this.mode)
    d.manualLockTs = this.manualLockTs
    d.isLoading = this.isLoading
    return d
  }
}
