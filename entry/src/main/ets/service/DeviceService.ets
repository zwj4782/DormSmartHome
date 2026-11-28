import { Device, DeviceType } from '../model/Device'

export class DeviceService {
  private static deviceList: Device[] = [
    new Device("1", "宿舍灯", DeviceType.LIGHT, 0, false),
    new Device("2", "空调", DeviceType.AC, 24, false, "制冷"),
    new Device("3", "风扇", DeviceType.FAN, 0, false),
    new Device("4", "插座", DeviceType.SOCKET, 0, false),
    new Device("5", "窗帘", DeviceType.CURTAIN, 0),
    new Device("6", "加湿器", DeviceType.HUMIDIFIER, 40)
  ]

  static getDeviceList(): Device[] {
    return DeviceService.deviceList
  }

  static getDeviceById(id: string): Device | undefined {
    return DeviceService.deviceList.find(item => item.id === id)
  }

  static saveDevice(device: Device): void {
    const idx = DeviceService.deviceList.findIndex(item => item.id === device.id)
    if (idx >= 0) {
      DeviceService.deviceList[idx] = device
    } else {
      DeviceService.deviceList.push(device)
    }
  }

  static setDeviceList(list: Device[]): void {
    DeviceService.deviceList = list
  }
}
