/*
import http from '@ohos.net.http';

export class ResponseResult {
  code: string;
  msg: string | Resource;
  data: string | Object | ArrayBuffer;

  constructor() {
    this.code = '';
    this.msg = '';
    this.data = '';
  }
}

export function httpRequestGet(url: string): Promise<ResponseResult> {
  let httpRequest = http.createHttp();
  let responseResult = httpRequest.request(url, {
    method: http.RequestMethod.GET,
    readTimeout: 60000,
    header: {
      'Content-Type': 'application/json'
    },
    connectTimeout: 60000
  });
  let serverData: ResponseResult = new ResponseResult();
  return responseResult.then((value: http.HttpResponse) => {
    if (value.responseCode === 200) {
      let result = `${value.result}`;
      let resultJson: ResponseResult = JSON.parse(result);
      if (resultJson.code === 'success') {
        serverData.data = resultJson.data;
      }
      serverData.code = resultJson.code;
      serverData.msg = resultJson.msg;
    } else {
      serverData.msg = `${value.responseCode}`;
    }
    return serverData;
  }).catch(() => {
    return serverData;
  })
}*/
