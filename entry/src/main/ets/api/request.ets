import axios, { AxiosError, AxiosHeaders, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios';

const service = axios.create({
  // 配置域名前缀

  baseURL: "http://192.168.31.252:8080",
  // baseURL: "http://192.168.123.189:8080",
  // baseURL: "http://192.168.31.108:8080",
  // baseURL: "http://192.168.31.108:8080",
  headers: {
    'Content-Type': 'application/json',
    "Channel": "B2B"
  }

})

// 添加请求拦截器
service.interceptors.request.use((config: InternalAxiosRequestConfig) => {
  console.log(`zzx request config ${JSON.stringify(config)}`)
  // 对请求数据做点什么
  return config;
}, (error: AxiosError) => {
  console.log(`zzx request error ${JSON.stringify(error)}`)
  // 对请求错误做些什么
  return Promise.resolve(error);
});
// 添加响应拦截器
service.interceptors.response.use((response: AxiosResponse) => {
  console.log(`zzx AxiosResponse = ${JSON.stringify(response)}`)
  return response;
}, (error: AxiosError) => {
  console.log(`anran AxiosError ${JSON.stringify(error)}`)

  // 如果连接出现异常抛出给上层处理
  // throw new Error(JSON.stringify(error))
  // 对响应错误做点什么
  return Promise.resolve(error);
});

export default service;