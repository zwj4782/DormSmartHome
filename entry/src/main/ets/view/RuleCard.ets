import { Rule } from '../model/Rule'

@Component
export struct RuleCard {
  @ObjectLink rule: Rule
  onToggle: (id: string, enabled: boolean) => void = () => {}

  build() {
    Row() {
      Column() {
        Text(this.rule.name)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Text(this.rule.desc)
          .fontSize(14)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Toggle({ type: ToggleType.Switch, isOn: this.rule.enabled })
        .onChange((isOn: boolean) => {
          this.onToggle(this.rule.id, isOn)
        })
    }
    .width('90%')
    .padding(16)
    .margin({ bottom: 10 })
    .borderRadius(12)
    .backgroundColor('#ffffff')
  }
}
