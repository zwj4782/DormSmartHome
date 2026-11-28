// service/RuleEngine.ets
import {Rule,RuleResult,AppliedAction,SkippedAction,RuleCondition} from '../model/Rule'
import {EnvState} from '../model/EnvState'
import {Device} from '../model/Device'

export class RuleEngine {
  private lastHitTs = new Map<string,number>();

  match(cond:RuleCondition, env:EnvState):boolean{
    let realVal:number;
    switch (cond.metric){
      case "temperature": realVal = env.temperature; break;
      case "humidity": realVal = env.humidity; break;
      case "light": realVal = env.light; break;
      case "hour": realVal = env.hour; break;
      default: return false;
    }
    switch (cond.op){
      case "gt": return realVal > cond.threshold;
      case "lt": return realVal < cond.threshold;
      case "eq": return realVal === cond.threshold;
    }
    return false;
  }

  evaluate(env:EnvState, devices:Device[], rules:Rule[]):RuleResult{
    const matched:Rule[] = [];
    const applied:AppliedAction[] = [];
    const skipped:SkippedAction[] = [];

    // 过滤启用规则，按优先级降序
    const sorted = rules.filter(r=>r.enabled).sort((a,b)=>b.priority - a.priority);

    for(const rule of sorted){
      if(!this.match(rule.condition,env)){
        this.lastHitTs.delete(rule.id);
        continue;
      }
      const hitTime = this.lastHitTs.get(rule.id)??0;
      if(hitTime ===0){
        this.lastHitTs.set(rule.id,env.updatedAt);
        continue;
      }
      // 判断持续时长
      const passMs = env.updatedAt - hitTime;
      if(passMs < rule.condition.durationSec *1000){
        continue;
      }

      matched.push(rule);
      for(const act of rule.actions){
        const targetDev = devices.find(d=>d.id === act.deviceId);
        if(!targetDev){
          skipped.push(new SkippedAction(act.deviceId,"设备不存在"));
          continue;
        }
        // 手动锁定：锁定时间没到，则跳过自动规则
        if(targetDev.manualLockTs > env.updatedAt){
          skipped.push(new SkippedAction(act.deviceId,"手动锁定中，自动规则不执行"));
          continue;
        }
        //冲突消解：同一个设备只保留第一个（高优先级）动作
        if(applied.some(x=>x.deviceId === act.deviceId)){
          continue;
        }
        applied.push(new AppliedAction(act.deviceId,act.command,act.value??0,rule.name));
      }
    }
    return new RuleResult(matched,applied,skipped);
  }
}