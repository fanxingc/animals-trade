import request from "./request";
import { AxiosResponse } from '@ohos/axios'



// 查找用户列表
export function test(){
  return request.get('/api/index/auto') as Promise<AxiosResponse<object, object>>
}