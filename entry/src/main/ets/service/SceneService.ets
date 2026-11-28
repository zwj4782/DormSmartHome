import { Rule } from '../model/Rule'

export class SceneService {
  private static ruleList: Rule[] = [
    new Rule(
      "r1",
      "夜间自动开灯",
      "光照低于 300 lux 时自动打开宿舍灯",
      { metric: 'light', op: 'lt', threshold: 300, durationSec: 0 },
      [{ deviceId: "1", command: 'on' }]
    ),
    new Rule(
      "r2",
      "高温自动开空调",
      "温度高于 28℃ 时自动打开空调制冷",
      { metric: 'temperature', op: 'gt', threshold: 28, durationSec: 0 },
      [{ deviceId: "2", command: 'on' }]
    )
  ]

  static getRuleList(): Rule[] {
    return SceneService.ruleList
  }

  static getRuleById(id: string): Rule | undefined {
    return SceneService.ruleList.find(item => item.id === id)
  }

  static saveRule(rule: Rule): void {
    const idx = SceneService.ruleList.findIndex(item => item.id === rule.id)
    if (idx >= 0) {
      SceneService.ruleList[idx] = rule
    } else {
      SceneService.ruleList.push(rule)
    }
  }

  static setRuleList(list: Rule[]): void {
    SceneService.ruleList = list
  }
}
