import { Device, DeviceType } from '../model/Device';
import { LogItem } from '../model/LogItem';
import { Rule } from '../model/Rule';

export class StorageService {
  private static deviceList: Device[] = [
    new Device("1", "宿舍灯", DeviceType.LIGHT, "个"),
    new Device("2", "空调", DeviceType.AC, "℃"),
    new Device("3", "风扇", DeviceType.FAN, "档"),
    new Device("4", "插座", DeviceType.SOCKET, "个"),
    new Device("5", "窗帘", DeviceType.CURTAIN, "%"),
    new Device("6", "加湿器", DeviceType.HUMIDIFIER, "%")
  ];
  private static logList: LogItem[] = [];
  private static ruleList: Rule[] = [];

  public static getDeviceList(): Device[] {
    return StorageService.deviceList;
  }

  public static getDeviceById(id: string): Device | null {
    return StorageService.deviceList.find(item => item.id === id) ?? null;
  }

  public static saveDeviceList(list: Device[]): void {
    StorageService.deviceList = list;
  }

  public static saveDevice(device: Device): void {
    const idx = StorageService.deviceList.findIndex(item => item.id === device.id);
    if (idx >= 0) {
      StorageService.deviceList[idx] = device;
    } else {
      StorageService.deviceList.push(device);
    }
  }

  public static getLogList(): LogItem[] {
    return StorageService.logList;
  }
  public static saveLogList(list: LogItem[]): void {
    StorageService.logList = list;
  }
  public static addLog(log: LogItem): void {
    StorageService.logList.push(log);
  }

  public static getRuleList(): Rule[] {
    return StorageService.ruleList;
  }
  public static saveRuleList(list: Rule[]): void {
    StorageService.ruleList = list;
  }
}