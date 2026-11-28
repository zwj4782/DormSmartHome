// service/SceneSimulator.ets
import {EnvState} from '../model/EnvState'

export class SceneSimulator{
  env:EnvState;
  private timerId:number|null = null;

  constructor(){
    this.env = new EnvState(25,60,800,14);
  }

  // 更新环境，钳制边界
  setEnv(temp:number,hum:number,light:number,hour:number){
    const t = Math.max(0,Math.min(40,temp));
    const h = Math.max(0,Math.min(100,hum));
    const l = Math.max(0,Math.min(2000,light));
    const ho = Math.max(0,Math.min(23,hour));
    this.env = new EnvState(t,h,l,ho);
  }

  // 开启定时自动演化
  startTick(onChange:(e:EnvState)=>void){
    if(this.timerId !== null) return;
    this.timerId = setInterval(()=>{
      // 简单仿真：小幅随机波动环境
      let nt = this.env.temperature + (Math.random()-0.5)*0.4;
      let nh = this.env.humidity + (Math.random()-0.5)*1;
      let nl = this.env.light + (Math.random()-0.5)*15;
      this.setEnv(nt,nh,nl,this.env.hour);
      onChange(this.env);
    },3000);
  }

  stopTick(){
    if(this.timerId !== null){
      clearInterval(this.timerId);
      this.timerId = null;
    }
  }
}