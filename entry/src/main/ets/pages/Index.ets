import router from '@ohos.router'
import { Device } from '../model/Device'
import { Rule } from '../model/Rule'
import { LogItem } from '../model/LogItem'
import { DeviceService } from '../service/DeviceService'
import { LogService } from '../service/LogService'
import { EnvService } from '../service/EnvService'
import { SceneService } from '../service/SceneService'
import { RuleEngine } from '../service/RuleEngine'
import { StorageService } from '../service/StorageService'
import { DeviceCard } from '../view/DeviceCard'
import { RuleCard } from '../view/RuleCard'
import { LogCard } from '../view/LogCard'

@Entry
@Component
struct Index {
  @State currentTab: number = 0
  @State deviceList: Device[] = []
  @State ruleList: Rule[] = []
  @State logList: LogItem[] = []
  @State temp: number = 25
  @State hum: number = 60
  @State light: number = 800
  @State autoRuleSwitch: boolean = false
  private engine: RuleEngine = new RuleEngine()

  async aboutToAppear() {
    // 冷启动：从本地持久化恢复设备、规则、日志
    const data = await StorageService.loadAll()
    if (data.devices.length > 0) {
      DeviceService.setDeviceList(data.devices)
    }
    if (data.rules.length > 0) {
      SceneService.setRuleList(data.rules)
    }
    if (data.logs.length > 0) {
      LogService.setLogList(data.logs)
    }

    this.deviceList = DeviceService.getDeviceList()
    this.ruleList = SceneService.getRuleList()
    this.logList = [...LogService.logList]
    this.temp = EnvService.getTemp()
    this.hum = EnvService.getHum()
    this.light = EnvService.getLight()
  }

  private persist() {
    StorageService.saveAll(
      DeviceService.getDeviceList(),
      SceneService.getRuleList(),
      LogService.logList
    )
  }

  // 依据当前环境评估并执行启用的规则
  private runRules() {
    const result = this.engine.evaluate(
      EnvService.getEnv(),
      DeviceService.getDeviceList(),
      SceneService.getRuleList()
    )

    result.applied.forEach(a => {
      const dev = DeviceService.getDeviceById(a.deviceId)
      const name = dev ? dev.name : a.deviceId
      LogService.addLog(`自动执行：${a.ruleName} → ${name} ${a.command}`, 'info', a.ruleName)
    })
    result.skipped.forEach(s => {
      LogService.addLog(`规则跳过：${s.reason}`, 'skip')
    })

    this.deviceList = [...DeviceService.getDeviceList()]
    this.logList = [...LogService.logList]
    this.persist()
  }

  private onAutoSwitch(isOn: boolean) {
    this.autoRuleSwitch = isOn
    if (isOn) {
      LogService.addLog('自动控制：已开启自动规则', 'info')
      this.runRules()
    } else {
      LogService.addLog('自动控制：已关闭自动规则', 'info')
      this.logList = [...LogService.logList]
      this.persist()
    }
  }

  private onRuleToggle(id: string, enabled: boolean) {
    const rule = SceneService.getRuleById(id)
    if (rule) {
      rule.enabled = enabled
      SceneService.saveRule(rule)
      LogService.addLog(`规则${enabled ? '启用' : '停用'}：${rule.name}`, 'info', rule.name)
      this.ruleList = [...SceneService.getRuleList()]
      this.logList = [...LogService.logList]
      if (this.autoRuleSwitch) {
        this.runRules()
      } else {
        this.persist()
      }
    }
  }

  build() {
    Column() {
      Tabs({ index: this.currentTab }) {
        // 总览
        TabContent() {
          Scroll() {
            Column({ space: 12 }) {
              Text("🏠 栖舍 | 智能宿舍总览")
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .margin({ bottom: 12 })
              Row() {
                Column() {
                  Text("🌡️ 温度")
                  Text(`${this.temp} ℃`).fontSize(22)
                }.flexGrow(1).alignItems(HorizontalAlign.Center)
                Column() {
                  Text("💧 湿度")
                  Text(`${this.hum} %`).fontSize(22)
                }.flexGrow(1).alignItems(HorizontalAlign.Center)
                Column() {
                  Text("☀️ 光照")
                  Text(`${this.light}`).fontSize(22)
                }.flexGrow(1).alignItems(HorizontalAlign.Center)
              }
              .width('90%')
              .padding(20)
              .backgroundColor('#4096ff')
              .borderRadius(16)

              Text("设备列表（点击设置调节参数）")
                .fontSize(16)
                .width('90%')
                .margin({ top: 10 })

              ForEach(this.deviceList, (item: Device) => {
                DeviceCard({
                  device: item,
                  cardClick: (id: string): void => {
                    router.pushUrl({ url: 'pages/DeviceDetailPage', params: { deviceId: id } })
                  }
                })
              }, (item: Device) => item.id)
            }
            .width('100%')
            .padding({ bottom: 20 })
          }
        }.tabBar("总览")

        // 自动控制
        TabContent() {
          Scroll() {
            Column({ space: 16 }) {
              Text("自动控制")
                .fontSize(24)
                .margin({ top: 20 })

              Row() {
                Text("开启自动规则")
                  .fontSize(18)
                Toggle({ type: ToggleType.Switch, isOn: this.autoRuleSwitch })
                  .onChange((isOn: boolean) => this.onAutoSwitch(isOn))
              }
              .width('85%')
              .justifyContent(FlexAlign.SpaceBetween)
              .padding(16)
              .backgroundColor('#ffffff')
              .borderRadius(12)

              Text("📜 当前规则")
                .fontSize(18)
                .margin({ top: 10 })

              ForEach(this.ruleList, (item: Rule) => {
                RuleCard({
                  rule: item,
                  onToggle: (id: string, enabled: boolean): void => this.onRuleToggle(id, enabled)
                })
              }, (item: Rule) => item.id)

              Text("开启开关后，系统根据环境参数自动控制设备")
                .fontSize(14)
                .fontColor('#888888')
            }
            .width('100%')
            .height('100%')
          }
        }.tabBar("自动控制")

        // 日志
        TabContent() {
          Scroll() {
            Column({ space: 8 }) {
              if (this.logList.length === 0) {
                Text("暂无操作日志")
                  .fontSize(16)
                  .fontColor('#999999')
                  .margin({ top: 30 })
              }
              ForEach(this.logList, (item: LogItem) => {
                LogCard({ logItem: item })
              }, (item: LogItem) => item.id)
            }
            .width('100%')
            .padding({ top: 12 })
          }
        }.tabBar("日志")
      }
      .barPosition(BarPosition.End)
      .barHeight(56)
      .onChange((idx: number) => {
        this.currentTab = idx
        if (idx === 2) {
          this.logList = [...LogService.logList]
        }
      })
    }
    .width('100%')
    .height('100%')
  }
}
