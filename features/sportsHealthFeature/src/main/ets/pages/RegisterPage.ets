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

import { CommonConstants as Const } from '../common/components/CommonConstants';

@Entry
@Component
struct RegisterPage {
  private uiContext: UIContext = this.getUIContext();

  build() {
    Column() {
      Stack() {
        Column() {
          Row() {
            Image($r('app.media.ic_logo'))
              .width(33)
              .height(33);
            Text('健康运动')
              .fontSize(27)
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bolder)
              .margin({ left: 10 });
          };

          Text('注册账号')
            .fontSize(18)
            .fontColor('rgba(100, 106, 115, 1)')
            .margin({ top: 8 });

          TextInput({ placeholder: '请输入账号' })
            .placeholderColor('#8F959E')
            .fontSize(15)
            .fontColor(Color.Black)
            .width('100%')
            .height(50)
            .borderRadius(10)
            .borderWidth(1)
            .borderColor('#D0D3D5')
            .backgroundColor(Color.White)
            .margin({ top: 50 });

          Row() {
            TextInput({ placeholder: '请输入验证码' })
              .placeholderColor('#8F959E')
              .fontSize(15)
              .fontColor(Color.Black)
              .width('70%')
              .height(50)
              .backgroundColor(Color.White);

            Row() {

            }
            .width(1)
            .height(30)
            .backgroundColor('rgba(216, 216, 216, 1)')
            .borderRadius(0.5);

            Text('获取验证码')
              .width('30%')
              .height(50)
              .fontColor('rgba(20, 86, 240, 1)')
              .fontSize(15)
              .textAlign(TextAlign.Center);
          }
          .width('100%')
          .height(50)
          .borderRadius(10)
          .borderWidth(1)
          .borderColor('#D0D3D5')
          .backgroundColor(Color.White)
          .margin({ top: 25 });

          TextInput({ placeholder: '请输入密码' })
            .type(InputType.Password)
            .enterKeyType(EnterKeyType.Done)
            .placeholderColor('#8F959E')
            .fontSize(15)
            .fontColor(Color.Black)
            .width('100%')
            .height(50)
            .borderRadius(10)
            .borderWidth(1)
            .borderColor('#D0D3D5')
            .backgroundColor(Color.White)
            .margin({ top: 25 });

          Column() {
            Text('注册')
              .width('100%')
              .height(50)
              .backgroundColor('rgba(20, 86, 240, 1)')
              .fontColor(Color.White)
              .fontSize(15)
              .textAlign(TextAlign.Center)
              .borderRadius(10);

            Row() {
              Text('已有账号？')
                .fontColor('rgba(143, 149, 158, 1)')
                .fontSize(14);
              Text('立即登录')
                .fontColor('rgba(20, 86, 240, 1)')
                .fontSize(14)
                .onClick(() => {
                  this.uiContext.getRouter().back();
                });
            }
            .margin({ top: 25 });
          }
          .margin({ top: 75 })
          .width('100%')
          .alignItems(HorizontalAlign.Center);
        }
        .width('100%')
        .height('100%')
        .alignItems(HorizontalAlign.Start)
        .padding({ left: 30, right: 30, top: 140 });
      }
      .width('100%')
      .height('100%');
    }
    .width(Const.THOUSANDTH_1000)
    .justifyContent(FlexAlign.Center);
  }
}