import router from '@ohos.router'
import { Device, DeviceType } from '../model/Device'
import { DeviceService } from '../service/DeviceService'
import { LogService } from '../service/LogService'
import { EnvService } from '../service/EnvService'
import { DeviceCard } from '../view/DeviceCard'

@Entry
@Component
struct Index {
  @State currentTab: number = 0
  @State deviceList: Device[] = []
  @State logList: string[] = []
  @State temp: number = 25
  @State hum: number = 60
  @State light: number = 800
  @State autoRuleSwitch: boolean = false
  @State ruleText: string = "光照低于300自动开灯；温度高于28自动开空调"

  aboutToAppear() {
    this.deviceList = DeviceService.getDeviceList()
    this.logList = LogService.logList
    this.temp = EnvService.getTemp()
    this.hum = EnvService.getHum()
    this.light = EnvService.getLight()
  }

  build() {
    Column() {
      Tabs({ index: this.currentTab }) {
        TabContent() {
          Scroll() {
            Column({ space: 12 }) {
              Column() {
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
                  cardClick: (id: string) => {
                    router.pushUrl({
                      url: 'pages/DeviceDetailPage',
                      params: {
                        deviceId: id
                      }
                    })
                  }
                })
              }, (item: Device) => item.id)

            }
            .width('100%')
            .padding({ bottom: 20 })
          }
        }.tabBar("总览")

        TabContent() {
          Column({ space: 20 }) {
            Text("自动控制")
              .fontSize(24)
              .margin({ top: 20 })

            Row() {
              Text("开启自动规则")
                .fontSize(18)
              Toggle({ type: ToggleType.Switch, isOn: this.autoRuleSwitch })
                .onChange((isOn: boolean) => {
                  this.autoRuleSwitch = isOn
                  if(isOn){
                    LogService.addLog("自动控制：已开启自动规则")
                  }else{
                    LogService.addLog("自动控制：已关闭自动规则")
                  }
                })
            }
            .width('85%')
            .justifyContent(FlexAlign.SpaceBetween)
            .padding(16)
            .backgroundColor('#ffffff')
            .borderRadius(12)

            Column() {
              Text("📜 当前规则")
                .fontSize(18)
                .margin({bottom:10})
              Text(this.ruleText)
                .fontSize(16)
                .fontColor('#555555')
            }
            .width('85%')
            .padding(16)
            .backgroundColor('#ffffff')
            .borderRadius(12)

            Text("开启开关后，系统根据环境参数自动控制设备")
              .fontSize(14)
              .fontColor('#888888')
          }
          .width('100%')
          .height('100%')
        }.tabBar("自动控制")

        TabContent() {
          Scroll() {
            Column({ space: 8 }) {
              ForEach(this.logList, (log: string) => {
                Text(log)
                  .width('90%')
                  .padding(12)
                  .backgroundColor('#f5f5f5')
                  .borderRadius(8)
              })
            }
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