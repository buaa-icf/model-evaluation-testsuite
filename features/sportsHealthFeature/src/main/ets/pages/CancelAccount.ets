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
struct CancelAccount {
  phone: string = '123456789';
  private uiContext: UIContext = this.getUIContext();

  build() {
    Column() {
      Row() {
        Image($r('app.media.LC'))
          .width(20)
          .height(20)
          .onClick(() => {
            this.uiContext.getRouter().back();
          });

        Text('验证身份');
        Text('');
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .backgroundColor(Color.White)
      .width('100%')
      .height(60);

      Text('您正在注销账号')
        .margin({ bottom: 10, top: 60 })
        .fontSize(18)
        .fontWeight(700);
      Text('必须先验证身份，请选择一种验证方式')
        .margin({ bottom: 50 });
      Row() {
        Row() {
          Image($r('app.media.mine_selected_not'))
            .width(40)
            .height(40);
          Column() {
            Text('通过绑定手机验证')
              .width('100%')
              .margin({ bottom: 5 });
            Text(`${this.phone.slice(0, 2) + '****' + this.phone.slice(-4)}`)
              .width('100%');
          }
          .margin({ left: 15 });
        };

        Image($r('app.media.recycle'))
          .width(20)
          .height(20);
      }
      .width('95%')
      .height(80)
      .backgroundColor(Color.White)
      .padding({ left: 15, right: 30 })
      .justifyContent(FlexAlign.SpaceBetween)
      .borderRadius(15)
      .onClick(() => {
        this.uiContext.getRouter().pushUrl({
          url: 'pages/SureCancel'
        });
      });
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#f6f6f7');
  }
}