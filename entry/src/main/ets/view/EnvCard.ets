import { EnvState } from '../model/EnvState'

@Component
export struct EnvCard {
  env: EnvState
  onEnvChange: (field: 'temperature' | 'humidity' | 'light' | 'hour', value: number) => void = () => {}

  build() {
    Column() {
      Text("环境参数")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 10 })

      Row() {
        Column() {
          Text(`温度：${this.env.temperature} ℃`)
          Slider({ value: this.env.temperature, min: 10, max: 40, step: 1 })
            .onChange((v: number) => this.onEnvChange('temperature', v))
        }.layoutWeight(1)

        Column() {
          Text(`湿度：${this.env.humidity} %`)
          Slider({ value: this.env.humidity, min: 20, max: 90, step: 1 })
            .onChange((v: number) => this.onEnvChange('humidity', v))
        }.layoutWeight(1)
      }
      .width('100%')
      .margin({ bottom: 8 })

      Row() {
        Column() {
          Text(`光照：${this.env.light} lux`)
          Slider({ value: this.env.light, min: 0, max: 1000, step: 10 })
            .onChange((v: number) => this.onEnvChange('light', v))
        }.layoutWeight(1)

        Column() {
          Text(`时间：${this.env.hour} 点`)
          Slider({ value: this.env.hour, min: 0, max: 23, step: 1 })
            .onChange((v: number) => this.onEnvChange('hour', v))
        }.layoutWeight(1)
      }
      .width('100%')
    }
    .width('100%')
    .padding(12)
    .borderRadius(12)
    .backgroundColor('#ffffff')
  }
}
