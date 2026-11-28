import { EnvState } from '../model/EnvState'

export class EnvService {
  private static env: EnvState = new EnvState(25, 60, 800, 14)

  static getEnv(): EnvState {
    return EnvService.env
  }

  static getTemp(): number {
    return EnvService.env.temperature
  }

  static getHum(): number {
    return EnvService.env.humidity
  }

  static getLight(): number {
    return EnvService.env.light
  }

  static setEnv(temp: number, hum: number, light: number, hour: number): void {
    EnvService.env = new EnvState(temp, hum, light, hour)
  }
}
