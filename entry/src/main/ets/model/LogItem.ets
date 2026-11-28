// model/LogItem.ets
export class LogItem {
  id: string;
  ts: number;
  ruleName: string;
  level: 'info' | 'warn' | 'skip';
  message: string;

  constructor(id: string, ts: number, ruleName: string, level: 'info' | 'warn' | 'skip', message: string) {
    this.id = id;
    this.ts = ts;
    this.ruleName = ruleName;
    this.level = level;
    this.message = message;
  }
}