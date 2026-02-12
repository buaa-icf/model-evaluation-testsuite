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

@Component
export struct PersonCenter {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column({ space: 10 }) {

        Flex({ direction: FlexDirection.Column }) {
          Row({ space: 10 }) {
            Text('头像')
              .height(30)
              .width('50.00%')
              .margin({ left: 20 })

            Image($r('app.media.ic_person'))
              .height('30.00vp')
              .width('30.00vp')
              .margin({ right: 20 })
            Image($r('app.media.novel_page_ad_arrow'))
              .height(30)
              .width(30)
              .margin({ right: 10 })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
          .padding({ top: '12vp', bottom: '12vp' })

          Divider().color(Color.Grey).width('90%').alignSelf(ItemAlign.Center);

          Row({ space: 10 }) {
            Text('昵称')
              .height(30)
              .width('50.00%')
              .margin({ left: 20 })

            Text('sadfssfd')
              .width('100.00vp')
              .height(30)
              .margin({ right: 20 })
            Image($r('app.media.novel_page_ad_arrow'))
              .height(30)
              .width(30)
              .margin({ right: 10 })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
          .padding({ top: '12vp', bottom: '12vp' })
          .onClick(() => {
          })

          Divider().color(Color.Grey).width('90%').alignSelf(ItemAlign.Center)

          Row({ space: 10 }) {
            Text('性别')
              .height(30)
              .width('50.00%')
              .margin({ left: 20 })

            Text('男')
              .height(30)
              .margin({ right: 20 })
              .width('100.00vp')
            Image($r('app.media.novel_page_ad_arrow'))
              .height(30)
              .width(30)
              .margin({ right: 10 })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
          .padding({ top: '12vp', bottom: '12vp' })
          .onClick(() => {
          })

          Divider().color(Color.Grey).width('90%').alignSelf(ItemAlign.Center)

          Row({ space: 10 }) {
            Text('生日')
              .height(30)
              .width('50.00%')
              .margin({ left: 20 })

            Text('1990-10-19')
              .height(30)
              .margin({ right: 20 })
              .width('100.vp')
            Image($r('app.media.novel_page_ad_arrow'))
              .height(30)
              .width(30)
              .margin({ right: 10 })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
          .padding({ top: '12vp', bottom: '12vp' })
          .onClick(() => {
          })
        }
        .backgroundColor('#ffbebcbc')
        .width('100%')
        .margin({ left: '12vp', right: '12vp' })
        .padding({ top: this.topRectHeight })
      }
    }
    .hideTitleBar(true)
  }
}
