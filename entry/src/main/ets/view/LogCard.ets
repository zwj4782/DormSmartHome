import { LogItem } from '../model/LogItem'

@Component
export struct LogCard {
  @ObjectLink logItem: LogItem

  private levelColor(): string {
    switch (this.logItem.level) {
      case 'warn': return '#ff9a2e'
      case 'skip': return '#888888'
      default: return '#4096ff'
    }
  }

  build() {
    Column() {
      Row() {
        Text(this.logItem.timeText)
          .fontSize(13)
          .fontColor('#999999')
        if (this.logItem.ruleName.length > 0) {
          Text(` · ${this.logItem.ruleName}`)
            .fontSize(13)
            .fontColor(this.levelColor())
        }
      }
      Text(this.logItem.message)
        .fontSize(15)
        .margin({ top: 4 })
    }
    .width('90%')
    .padding(12)
    .margin({ bottom: 8 })
    .borderRadius(8)
    .backgroundColor('#f5f5f5')
    .alignItems(HorizontalAlign.Start)
  }
}
