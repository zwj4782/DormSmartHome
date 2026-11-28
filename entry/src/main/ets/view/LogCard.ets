import { LogItem } from '../model/LogItem'

@ComponentV2
export struct LogCard {
  @Require @Param logItem: LogItem
  build() {
    Column() {
      Text(this.logItem.time)
        .fontSize(14)
      Text(this.logItem.content)
        .fontSize(14)
    }
    .width('90%')
    .padding(12)
    .margin({ bottom: 8 })
    .borderRadius(8)
    .border({ width: 1, color: '#ccc' })
  }
}