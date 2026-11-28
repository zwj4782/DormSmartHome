import preferences from '@ohos.data.preferences'
import common from '@ohos.app.ability.common'
import { Device, DeviceType } from '../model/Device'
import { Rule } from '../model/Rule'
import { LogItem } from '../model/LogItem'

const STORE_NAME = 'smart_dorm'

interface PersistData {
  devices: Device[]
  rules: Rule[]
  logs: LogItem[]
}

export class StorageService {
  private static prefs: preferences.Preferences | null = null

  static async init(context: common.UIAbilityContext): Promise<void> {
    StorageService.prefs = await preferences.getPreferences(context, STORE_NAME)
  }

  static async saveAll(devices: Device[], rules: Rule[], logs: LogItem[]): Promise<void> {
    if (!StorageService.prefs) {
      return
    }
    await StorageService.prefs.put('devices', JSON.stringify(devices))
    await StorageService.prefs.put('rules', JSON.stringify(rules))
    await StorageService.prefs.put('logs', JSON.stringify(logs))
    await StorageService.prefs.flush()
  }

  static async loadAll(): Promise<PersistData> {
    const empty: PersistData = { devices: [], rules: [], logs: [] }
    if (!StorageService.prefs) {
      return empty
    }
    const devStr = (await StorageService.prefs.get('devices', '[]')) as string
    const ruleStr = (await StorageService.prefs.get('rules', '[]')) as string
    const logStr = (await StorageService.prefs.get('logs', '[]')) as string

    const rawDevices = JSON.parse(devStr) as Array<Record<string, Object>>
    const devices = rawDevices.map(item => new Device(
      item.id as string,
      item.name as string,
      item.type as DeviceType,
      item.value as number,
      (item.power as boolean) ?? false,
      (item.mode as string) ?? '制冷'
    ))

    const rawRules = JSON.parse(ruleStr) as Rule[]
    const rules = rawRules.map(item => new Rule(
      item.id, item.name, item.desc ?? "", item.condition, item.actions
    ))

    const rawLogs = JSON.parse(logStr) as LogItem[]
    const logs = rawLogs.map(item => new LogItem(
      item.id, item.ts, item.level as 'info' | 'warn' | 'skip', item.message, item.ruleName ?? ""
    ))
    return { devices, rules, logs }
  }

  static async clear(): Promise<void> {
    if (!StorageService.prefs) {
      return
    }
    await StorageService.prefs.clear()
    await StorageService.prefs.flush()
  }
}
