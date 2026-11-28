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
  constructor(id: string, name: string, type: DeviceType, value: number) {
    this.id = id
    this.name = name
    this.type = type
    this.value = value
  }
}