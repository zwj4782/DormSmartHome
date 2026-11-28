export class LogService {
  static logList: string[] = []
  static addLog(msg: string) {
    const time = new Date().toLocaleString()
    LogService.logList.push(`[${time}] ${msg}`)
  }
}