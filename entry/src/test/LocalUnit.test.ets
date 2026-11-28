import { describe, it, expect } from '@ohos/hypium';
import { RuleEngine } from '../main/ets/service/RuleEngine';
import { Device, DeviceType } from '../main/ets/model/Device';
import { Rule } from '../main/ets/model/Rule';
import { EnvState } from '../main/ets/model/EnvState';

function makeDevices(): Device[] {
  return [
    new Device('1', '宿舍灯', DeviceType.LIGHT, 0, false),
    new Device('2', '空调', DeviceType.AC, 24, false, '制冷')
  ];
}

function hotRule(): Rule {
  return new Rule('r2', '高温自动开空调', '温度高于28℃自动开启空调制冷',
    { metric: 'temperature', op: 'gt', threshold: 28, durationSec: 0 },
    [{ deviceId: '2', command: 'on' }]);
}

export default function localUnitTest() {
  describe('RuleEngineTest', () => {
    // 正常用例：高温环境命中规则，空调开启，产生一条已执行动作
    it('normal_hotEnv_airConditionerOn', 0, () => {
      const engine = new RuleEngine();
      const env = new EnvState(30.5, 65, 180, 21);
      const devices = makeDevices();
      const rules: Rule[] = [hotRule()];

      const result = engine.evaluate(env, devices, rules);

      expect(result.matched.length).assertEqual(1);
      expect(result.applied.length).assertEqual(1);
      const ac = devices.find((d: Device) => d.id === '2') as Device;
      expect(ac.power).assertEqual(true);
    });

    // 边界用例：温度恰等于阈值28，严格大于语义下不命中，设备保持原状态
    it('boundary_temperatureEqualThreshold_notMatched', 0, () => {
      const engine = new RuleEngine();
      const env = new EnvState(28.0, 60, 800, 14);
      const devices = makeDevices();
      const rules: Rule[] = [hotRule()];

      const result = engine.evaluate(env, devices, rules);

      expect(result.matched.length).assertEqual(0);
      expect(result.applied.length).assertEqual(0);
      const ac = devices.find((d: Device) => d.id === '2') as Device;
      expect(ac.power).assertEqual(false);
    });

    // 异常用例：动作指向不存在的设备编号，该动作被跳过，不产生已执行动作
    it('exception_deviceNotFound_skipped', 0, () => {
      const engine = new RuleEngine();
      const env = new EnvState(30.5, 65, 180, 21);
      const devices = makeDevices();
      const badRule = new Rule('r3', '异常规则', '动作指向不存在的设备',
        { metric: 'temperature', op: 'gt', threshold: 28, durationSec: 0 },
        [{ deviceId: '999', command: 'on' }]);

      const result = engine.evaluate(env, devices, [badRule]);

      expect(result.skipped.length).assertEqual(1);
      expect(result.applied.length).assertEqual(0);
    });

    // 边界用例：规则要求持续高温30秒，首次命中仅记录时间戳；间隔不足30秒再次评估仍不执行
    it('boundary_durationNotEnough_notApplied', 0, () => {
      const engine = new RuleEngine();
      const devices = makeDevices();
      const durRule = new Rule('r4', '持续高温开空调', '连续30秒高温才开启空调',
        { metric: 'temperature', op: 'gt', threshold: 28, durationSec: 30 },
        [{ deviceId: '2', command: 'on' }]);

      const first = engine.evaluate(new EnvState(31, 65, 180, 21), devices, [durRule]);
      expect(first.matched.length).assertEqual(0);
      expect(first.applied.length).assertEqual(0);

      // 两次评估间隔仅毫秒级，未达到30秒持续时长，仍不执行
      const second = engine.evaluate(new EnvState(31, 65, 180, 21), devices, [durRule]);
      expect(second.matched.length).assertEqual(0);
      expect(second.applied.length).assertEqual(0);
    });

    // 异常用例：threshold 传入 NaN，比较结果为 false，规则不命中，不抛异常
    it('exception_nanThreshold_notMatched', 0, () => {
      const engine = new RuleEngine();
      const nanRule = new Rule('r5', '非法阈值规则', 'threshold 为 NaN 的规则',
        { metric: 'temperature', op: 'gt', threshold: NaN, durationSec: 0 },
        [{ deviceId: '2', command: 'on' }]);

      const result = engine.evaluate(new EnvState(30, 60, 800, 14), makeDevices(), [nanRule]);

      expect(result.matched.length).assertEqual(0);
      expect(result.applied.length).assertEqual(0);
    });

    // 异常用例：规则列表为空，evaluate 返回空结果，不抛异常
    it('exception_emptyRuleList_returnEmpty', 0, () => {
      const engine = new RuleEngine();
      const env = new EnvState(25, 60, 800, 14);

      const result = engine.evaluate(env, makeDevices(), []);

      expect(result.matched.length).assertEqual(0);
      expect(result.applied.length).assertEqual(0);
      expect(result.skipped.length).assertEqual(0);
    });
  });
}
