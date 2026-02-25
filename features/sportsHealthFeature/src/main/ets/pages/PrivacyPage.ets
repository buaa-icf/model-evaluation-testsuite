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

@Entry
@Component
struct PrivacyPage {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    Column() {
      Row() {
        RelativeContainer() {
          Image($r('app.media.back'))
            .width(20)
            .height(20)
            .alignRules({
              center: { anchor: '__container__', align: VerticalAlign.Center },
              left: { anchor: '__container__', align: HorizontalAlign.Start }
            })
            .id('back')
            .margin({ left: this.getUIContext().vp2px(5) })
            .onClick(() => {
              this.getUIContext().getRouter().back();
            });
          Text('隐私协议').alignRules({
            middle: { anchor: '__container__', align: HorizontalAlign.Center },
            center: { anchor: 'back', align: VerticalAlign.Center },
          }).fontWeight(FontWeight.Medium).fontColor('333333').id('text');
        };
      }
      .width('100%').backgroundColor(Color.White).height(this.getUIContext().vp2px(10));

      Divider().strokeWidth(5).color('f5f5f5');

      Column() {
        Text('仅供演示')
          .fontSize(20);
        Text('仅供演示')
          .fontSize(20);
        Text('仅供演示')
          .fontSize(20);
      }
      .width('100%')
      .height(150);
    }
    .width('100%')
    .height('100%')
    .padding({
      top: this.topRectHeight
    });
  }
}
