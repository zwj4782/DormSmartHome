// model/LogItem.ets
@Observed
export class LogItem {
  id: string
  ts: number
  level: 'info' | 'warn' | 'skip'
  message: string
  ruleName: string

  constructor(id: string, ts: number, level: 'info' | 'warn' | 'skip',
    message: string, ruleName: string = "") {
    this.id = id
    this.ts = ts
    this.level = level
    this.message = message
    this.ruleName = ruleName
  }

  // 格式化为页面展示用的时间字符串
  get timeText(): string {
    const d = new Date(this.ts)
    const pad = (n: number) => n.toString().padStart(2, '0')
    return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())} ` +
      `${pad(d.getHours())}:${pad(d.getMinutes())}:${pad(d.getSeconds())}`
  }
}
