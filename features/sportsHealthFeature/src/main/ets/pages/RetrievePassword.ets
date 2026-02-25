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
struct RetrievePassword {
  @State phone: string = '123456789';
  @State newPassword: string = '987654321';
  @State code: string = '123456';
  @State count: number = 0;
  private interval: number | null = null;
  private uiContext: UIContext = this.getUIContext();
  private promptAction: PromptAction = this.uiContext.getPromptAction();

  build() {
    Column() {
      Text('请输入用户绑定的手机号').width('100%').margin({ top: 20 });
      TextInput({ placeholder: '请输入电话', text: this.phone })
        .margin({ top: 20 })
        .onChange((value) => {
          this.phone = value;
        });
      Text('设置新的密码').margin({ top: 20 })
        .width('100%');
      TextInput({ placeholder: '请输入新密码', text: this.newPassword })
        .type(InputType.Password)
        .margin({ top: 20 })
        .onChange((value) => {
          this.newPassword = value;
        });
      Text('请输入收到的验证码').margin({ top: 20 })
        .width('100%');
      TextInput({ placeholder: '请输入新密码', text: this.code })
        .margin({ top: 20 })
        .onChange((value) => {
          this.code = value;
        });
      Row() {
        Button(`${this.count === 0 ? '获取验证码' : this.count + 's'}`)
          .width('40%')
          .margin({ top: 30 })
          .backgroundColor(this.count !== 0 ? '#eeeeee' : '')
          .fontColor(this.count !== 0 ? Color.Black : '')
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

        Button('修改密码')
          .width('40%')
          .margin({ top: 30 })
          .onClick(() => {
            if (this.code === '123456') {
              this.promptAction.showToast({
                message: '修改成功，去登陆吧'
              });
              this.uiContext.getRouter().pushUrl({
                url: 'pages/loginpagedrecotry/LoginPage2'
              });
            } else {
              this.promptAction.showToast({
                message: '验证码不正确，请重新输入'
              });
            }
          });

      }.justifyContent(FlexAlign.SpaceAround).width('100%');

    }.width('100%').height('100%').padding(20);
  }
}