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

import { PromptAction } from '@kit.ArkUI';

@Entry
@Component
struct SureCancel {
  @State count: number = 0;
  phone: string = '123456789';
  @State code: string = '123456';
  private interval: number | null = null;
  private uiContext: UIContext = this.getUIContext();
  private promptAction: PromptAction = this.uiContext.getPromptAction();

  build() {
    Column() {
      Row() {
        Image($r('app.media.LC'))
          .width(20)
          .height(20)
          .onClick(() => {
            this.uiContext.getRouter().back();
          });

        Text('输入验证码');
        Text('');
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .backgroundColor(Color.White)
      .width('100%')
      .height(60);

      Text(`${'向' + this.phone.slice(0, 2) + '****' + this.phone.slice(-4)}` + '发送验证码')
        .margin({ bottom: 10, top: 60 })
        .fontSize(18);
      Text(`${this.count === 0 ? '发送验证码' : this.count + 's'}`)
        .margin({ bottom: 50 })
        .fontColor(this.count === 0 ? Color.Blue : '#e6e6e6')
        .onClick(() => {
          if (this.count === 0) {
            this.count = 59;
            this.interval = setInterval(() => {
              if (this.count > 0) {
                this.count--;
              } else {
                clearInterval(this.interval);
              }
            }, 1000);
            this.promptAction.showToast({
              message: '验证码已发送'
            });
          }
        });
      TextInput({ placeholder: '输入验证码', text: this.code })
        .backgroundColor(Color.White)
        .width('95%')
        .margin({ top: 20 })
        .onChange((value) => {
          this.code = value;
        });
      Button('确认注销')
        .width('95%')
        .height(40)
        .margin({ top: 30 })
        .fontWeight(400)
        .onClick(() => {
          if (this.code === '123456') {
            this.promptAction.showToast({
              message: '您的账号已注销'
            });

          } else {
            this.promptAction.showToast({
              message: '验证码不正确，请重新输入'
            });
          }
        });
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#f6f6f7');
  }
}