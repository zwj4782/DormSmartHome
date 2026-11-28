// model/Rule.ets
export interface RuleCondition {
  metric: 'temperature' | 'humidity' | 'light' | 'hour';
  op: 'gt' | 'lt' | 'eq';
  threshold: number;
  durationSec: number;
}

export interface RuleAction {
  deviceId: string;
  command: 'on' | 'off' | 'setValue';
  value?: number;
}

@Observed
export class Rule {
  id: string;
  name: string;
  desc: string;
  enabled: boolean = true;
  priority: number = 1;
  condition: RuleCondition;
  actions: RuleAction[];

  constructor(id: string, name: string, desc: string, condition: RuleCondition, actions: RuleAction[]) {
    this.id = id;
    this.name = name;
    this.desc = desc;
    this.condition = condition;
    this.actions = actions;
  }
}

// 规则执行返回结果模型
export class AppliedAction {
  deviceId: string;
  command: string;
  value: number;
  ruleName: string;
  constructor(deviceId: string, command: string, value: number, ruleName: string) {
    this.deviceId = deviceId;
    this.command = command;
    this.value = value;
    this.ruleName = ruleName;
  }
}

export class SkippedAction {
  deviceId: string;
  reason: string;
  constructor(deviceId: string, reason: string) {
    this.deviceId = deviceId;
    this.reason = reason;
  }
}

export class RuleResult {
  matched: Rule[];
  applied: AppliedAction[];
  skipped: SkippedAction[];
  constructor(matched: Rule[], applied: AppliedAction[], skipped: SkippedAction[]) {
    this.matched = matched;
    this.applied = applied;
    this.skipped = skipped;
  }
}
