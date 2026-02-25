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

import web_webview from '@ohos.web.webview';

function isLoginClickable(username: string, password: string): boolean {
  return username !== '' && password !== '';
}

@Component
export struct LoginPage {
  @State username: string = '';
  @State password: string = '';
  controller: web_webview.WebviewController = new web_webview.WebviewController();
  @Consume('pageStack') pageStack: NavPathStack;

  build() {
    NavDestination() {
      Stack() {
        Image($r('app.media.logo_background_1'))
          .margin({ top: 2 })
          .height('100%')
          .width('100%');
        Column() {
          Image($r('app.media.img_4'))
            .width(160)
            .height(100)
            .margin({ top: 105 });

          TextInput({ placeholder: '手机号/邮件地址/账号名', text: this.username })
            .margin({ top: 20 })
            .onChange((value) => {
              this.username = value;
            })
            .height(62)
            .margin({ top: 99 })
            .width(355)
            .backgroundColor(Color.White);
          TextInput({ placeholder: '密码', text: this.password })
            .type(InputType.Password)
            .margin({ top: 20 })
            .onChange((value) => {
              this.password = value;
            })
            .height(62)
            .margin({ top: 15 })
            .width(355)
            .backgroundColor(Color.White);

          Row() {
            Text('短信验证码登录').fontColor('#0078fd')
              .onClick(() => {
                this.pageStack.replacePathByName('VerifyPage', null);
              });
          }.justifyContent(FlexAlign.SpaceBetween).width('100%')
          .margin({ top: 19, right: -1 });


          Button('登录')
            .width('110%')
            .margin({ top: 252 })
            .enabled(isLoginClickable(this.username, this.password))
            .onClick(() => {
              this.pageStack.replacePathByName('MainPage', null);
            })
            .height(50)
            .margin({ top: 200 });

          Row({ space: 20 }) {
            Row() {
              Text('注册账号')
                .fontColor('#0059f5')
                .onClick(() => {
                  this.pageStack.pushPathByName('VerifyPage', null);
                });
            };

            Row() {
              Text('忘记密码').fontColor('#0059f5')
                .onClick(() => {
                  this.pageStack.pushPathByName('VerifyPage', null);
                });
            };
          }.width('50%').margin({ top: 20 });

        }.width('100%').height('100%').padding(20);
      };
    }.hideTitleBar(true)
    .backgroundColor('#b6bdbd');
  }
}