import { Rule } from '../model/Rule'

@ComponentV2
export struct RuleCard {
  @Require @Param rule: Rule
  build() {
    Column() {
      Text(this.rule.name)
        .fontSize(18)
      Text(this.rule.desc)
        .fontSize(14)
    }
    .width('90%')
    .padding(12)
    .margin({ bottom: 8 })
    .borderRadius(8)
    .border({ width: 1, color: '#ccc' })
  }
}