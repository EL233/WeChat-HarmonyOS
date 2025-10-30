import http from '@ohos.net.http'  //导入http模块，用于发起网络请求
import { JSON } from '@kit.ArkTS'
import { ChatResponse } from '../models/chats'

//创建一个Http对象，用于后续发起网络请求
const req = http.createHttp()

export async function requestMessage(content: string) {
  try {
    const res =
      await req.request(`https://api.sizhi.com/chat?appid=21de73bc7980410ab0902389f1033a9e&userid=littlecareless&spoken=${encodeURIComponent(content)}`)
    const result = JSON.parse(res.result as string) as ChatResponse
    return result
  } catch (error) {
    return Promise.reject(error)
  }
}

