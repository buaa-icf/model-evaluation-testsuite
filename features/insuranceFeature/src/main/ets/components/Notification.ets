/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

@Component
export struct Notification{

  @Styles
  cardStyle(){
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius($r('sys.float.popup_border_radius'))
    .margin({ bottom: '12vp' })
  }

  build() {
    Row() {
      Flex({ wrap: FlexWrap.NoWrap}) {
        Image($r('app.media.message'))
          .width('16vp')
          .height('16vp')
          .margin({
            right: '8vp',
          })
        Text($r('app.string.notification_content'))
          .fontSize(14)
          .fontColor($r('sys.color.black'))
          .opacity(0.9)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis})
          .fontWeight('regular')
      }
    }
    .padding('12vp')
    .cardStyle()
  }
}