// model/EnvState.ets
export class EnvState {
  temperature: number;
  humidity: number;
  light: number;
  hour: number;
  updatedAt: number;

  constructor(temperature: number, humidity: number, light: number, hour: number) {
    this.temperature = temperature;
    this.humidity = humidity;
    this.light = light;
    this.hour = hour;
    this.updatedAt = Date.now();
  }
}