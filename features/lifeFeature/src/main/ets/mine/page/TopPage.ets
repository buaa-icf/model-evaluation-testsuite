/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

@Component
export struct TopPage {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    Column() {
      Row() {
        this.InfoBuilder()
        Row() {
          this.rightConner()
        }.margin({
          top: -35,
          left: '25%'
        })
      }.width('90%').margin({
        top: 20
      })

      Row() {
        this.opBuilder()
      }.margin({
        top: 20
      })
    }
    .width('100%')
    .height(200)
    .backgroundImage($rawfile('bg.jpg'))
    .backgroundImageSize({ width: '100%', height: 200 })
    .padding({ top: this.getUIContext().px2vp(this.topRectHeight) })
  }

  @Builder
  InfoBuilder() {
    Row({ space: 10 }) {
      Image($rawfile('avatar.PNG')).width(60)
      Column() {
        Row() {
          Text($r('app.string.my_name')).fontSize(20).fontColor(Color.White).fontWeight(FontWeight.Bold)
          Image($rawfile('image.png.PNG')).width(40)
        }.justifyContent(FlexAlign.SpaceEvenly)

        Row() {
          Image($rawfile('bg2.png')).width(20)
          Text($r('app.string.certification_status')).fontSize(13).fontColor(Color.White)
        }
        .backgroundImage($rawfile('bg.jpg'))
        .width(80)
        .height(30)
        .borderRadius(5)
        .justifyContent(FlexAlign.SpaceEvenly)
      }.alignItems(HorizontalAlign.Start)
    }
  }

  @Builder
  rightConner() {
    Row({ space: 10 }) {
      Image($rawfile('ic_public_message_point_border.PNG')).width(20)
      Image($rawfile('ic_public_setting_border.PNG')).width(20)
    }
  }

  @Builder
  opBuilder() {
    Row() {
      Column() {
        Image($rawfile('bg3.png')).width(40)
        Text($r('app.string.my_account'))
      }

      Divider().vertical(true).height(40).color(Color.Gray)
      Column() {
        Image($rawfile('bg4.png')).width(40)
        Text($r('app.string.security_center'))
      }
    }
    .backgroundColor(Color.White)
    .width('90%')
    .height(100)
    .borderRadius(10)
    .justifyContent(FlexAlign.SpaceEvenly)
  }
}
