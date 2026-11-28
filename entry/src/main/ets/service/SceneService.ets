import { Rule } from '../model/Rule'

export class SceneService {
  static getRules(): Rule[] {
    return [
      new Rule("r1", "开灯", "点击开启宿舍灯光"),
      new Rule("r2", "开空调", "点击开启空调降温")
    ]
  }
}