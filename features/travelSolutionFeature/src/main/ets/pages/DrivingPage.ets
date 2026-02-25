/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

@Entry
@Component
struct DrivingPage {
  build() {
    Column() {
      Text('地铁乘车码')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.White)
        .margin({ top: '84vp' })
      Text('扫描二维码，轻松乘车')
        .fontSize(16)
        .fontColor('#ccffffff')
        .padding({
          left: '20vp',
          right: '20vp',
          top: '4vp',
          bottom: '4vp'
        })
        .border({
          width: '1vp',
          color: '#33ffffff',
          radius: '8vp'
        })
        .margin({
          top: '8vp',
          bottom: '34vp'
        })
      Image($r('app.media.QR_code'))
        .width(280)
        .height(280)
        .borderRadius(10)
    }
    .height('100%')
    .width('100%')
    .linearGradient({
      direction: GradientDirection.Bottom,
      colors: [['#0a57f9', 0], ['#9abbff', 0.55], ['#f1f3f5', 0.95], ['#f1f3f5', 1]]
    })
  }
}

export default DrivingPage;