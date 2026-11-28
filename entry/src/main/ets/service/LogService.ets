import { LogItem } from '../model/LogItem'

export class LogService {
  private static logs: LogItem[] = []
  private static seq: number = 0

  static get logList(): LogItem[] {
    return LogService.logs
  }

  static addLog(message: string, level: 'info' | 'warn' | 'skip' = 'info', ruleName: string = ""): void {
    LogService.seq += 1
    const log = new LogItem(`log_${LogService.seq}`, Date.now(), level, message, ruleName)
    LogService.logs.push(log)
    // 仅保留最近 200 条，避免内存无限增长
    if (LogService.logs.length > 200) {
      LogService.logs.shift()
    }
  }

  static setLogList(list: LogItem[]): void {
    LogService.logs = list
    LogService.seq = list.length
  }

  static clear(): void {
    LogService.logs = []
    LogService.seq = 0
  }
}
