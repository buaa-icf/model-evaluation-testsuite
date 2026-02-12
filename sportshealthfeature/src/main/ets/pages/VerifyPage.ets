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

import { CommonConstants } from '../common/components/CommonConstants';
import { PromptAction } from '@kit.ArkUI';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

function isLoginClickable(phone: string, code: string): boolean {
  return phone !== '' && code !== '';
}

@Component
export struct VerifyPage {
  @State phone: string = '';
  @State code: string = '';
  @State submitCode: string = '';
  @Consume('pageStack') pageStack: NavPathStack;
  pageInfos: NavPathStack | null = null;
  private uiContext: UIContext = this.getUIContext();
  private promptAction: PromptAction = this.uiContext.getPromptAction();

  build() {
    NavDestination() {
      GridRow({
        breakpoints: {
          value: ['200vp', '300vp', '400vp', '500vp', '600vp'],
          reference: BreakpointsReference.WindowSize
        }
      }) {
        GridCol({
          span: {
            xs: 12,
            sm: 12,
            md: 12,
            lg: 10,
            xl: 10,
            xxl: 8
          },
          offset: {
            xs: 0,
            sm: 0,
            md: 0,
            lg: 1,
            xl: 1,
            xxl: 2,
          }
        }) {
          Stack({ alignContent: Alignment.TopStart }) {
            Column() {
              Image($r('app.media.ic_logo'))
                .width($r('app.float.logo_image_size'))
                .height($r('app.float.logo_image_size'))
                .margin({
                  top: $r('app.float.logo_margin_top'),
                  bottom: $r('app.float.logo_margin_bottom')
                });
              Text($r('app.string.login_page'))
                .fontSize($r('app.float.page_title_text_size'))
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.title_text_color'));

              Text($r('app.string.login_more'))
                .fontSize($r('app.float.normal_text_size'))
                .fontColor($r('app.color.login_more_text_color'))
                .margin({
                  bottom: $r('app.float.login_more_margin_bottom'),
                  top: $r('app.float.login_more_margin_top')
                });

              Column() {
                TextInput({ placeholder: $r('app.string.phone_number') })
                  .maxLength(CommonConstants.INPUT_ACCOUNT_LENGTH)
                  .placeholderColor($r('app.color.placeholder_color'))
                  .backgroundColor(($r('app.color.start_window_background')))
                  .height($r('app.float.login_input_height'))
                  .fontSize($r('app.float.big_text_size'))
                  .padding({
                    left: $r('app.float.input_padding'),
                    right: $r('app.float.input_padding')
                  })
                  .onChange((value: string) => {
                    this.phone = value;
                  });

                Line()
                  .width(CommonConstants.FULL_PARENT)
                  .height($r('app.float.line_height'))
                  .backgroundColor($r('app.color.line_color'))
                  .margin({
                    left: $r('app.float.line_margin'),
                    right: $r('app.float.line_margin')
                  });
                Row() {
                  TextInput({ placeholder: $r('app.string.verify_code') })
                    .maxLength(CommonConstants.INPUT_PASSWORD_LENGTH)
                    .width(`calc(100% - 80vp)`)
                    .placeholderColor($r('app.color.placeholder_color'))
                    .backgroundColor(($r('app.color.start_window_background')))
                    .height($r('app.float.login_input_height'))
                    .fontSize($r('app.float.big_text_size'))
                    .padding({
                      left: $r('app.float.input_padding'),
                      right: $r('app.float.input_padding')
                    })
                    .onChange((value: string) => {
                      this.code = value;
                    });
                  Text('验证码')
                    .width(80)
                    .fontColor($r('app.color.login_blue_text_color'))
                    .fontSize($r('app.float.small_text_size'))
                    .fontWeight(FontWeight.Medium)
                    .margin({
                      left: $r('app.float.forgot_margin'),
                      right: $r('app.float.forgot_margin')
                    })
                    .onClick(() => {
                      if (this.phone === '') {
                        this.promptAction.showToast({
                          message: '请输入手机号码！',
                          duration: CommonConstants.ADVERTISING_INTERVAL_TIME
                        });
                        return;
                      }
                      let rand = cryptoFramework.createRandom();
                      let randData = rand.generateRandomSync(1);
                      let index: number = Math.floor(randData.data[0] * 3 / 256);
                      this.submitCode = CommonConstants.VERIFY_NUMBER_LIST[index];
                      hilog.info(0x00, '', '', this.submitCode);

                      this.promptAction.showToast({
                        message: '验证码已生成，请在控制台中查看',
                        duration: CommonConstants.ADVERTISING_INTERVAL_TIME
                      });
                    });

                }
                .width(CommonConstants.FULL_PARENT)
                .justifyContent(FlexAlign.SpaceBetween);

              }
              .padding({
                top: $r('app.float.background_text_margin'),
                bottom: $r('app.float.background_text_margin')
              })
              .width(CommonConstants.FULL_PARENT)
              .backgroundColor($r('app.color.start_window_background'))
              .borderRadius($r('app.float.background_border_radius'));

              Row() {
                Text($r('app.string.verify_login'))
                  .fontColor($r('app.color.login_blue_text_color'))
                  .fontSize($r('app.float.small_text_size'))
                  .fontWeight(FontWeight.Medium)
                  .margin({
                    left: $r('app.float.forgot_margin'),
                    right: $r('app.float.forgot_margin')
                  })
                  .onClick(() => {
                    this.phone = '';
                    this.code = '';
                    this.pageStack.replacePathByName('LoginPage', null);
                  });
              }
              .justifyContent(FlexAlign.SpaceBetween)
              .width(CommonConstants.FULL_PARENT)
              .margin({ top: $r('app.float.forgot_margin_top') });

              Blank();

              Button($r('app.string.login'), { type: ButtonType.Capsule })
                .width(CommonConstants.BUTTON_WIDTH)
                .height($r('app.float.login_button_height'))
                .fontSize($r('app.float.normal_text_size'))
                .fontWeight(FontWeight.Medium)
                .enabled(isLoginClickable(this.phone, this.code))
                .backgroundColor(isLoginClickable(this.phone, this.code) ? $r('app.color.login_button_color') :
                  $r('app.color.login_button_disable'))
                .fontColor(isLoginClickable(this.phone, this.code) ? Color.White : $r('app.color.login_font_disable'))
                .margin({
                  top: $r('app.float.login_button_margin_top'),
                  bottom: $r('app.float.login_button_margin_bottom')
                })
                .onClick(() => {
                  if (this.code === this.submitCode) {
                    this.pageStack.replacePathByName('MainPage', null);
                  } else {
                    this.promptAction.showToast({
                      message: '请输入正确的验证码！',
                      duration: CommonConstants.ADVERTISING_INTERVAL_TIME
                    });
                  }
                });
            }
            .backgroundColor($r('app.color.background'))
            .height(CommonConstants.FULL_PARENT)
            .width(CommonConstants.FULL_PARENT)
            .justifyContent(FlexAlign.Center)
            .padding({
              left: $r('app.float.login_padding'),
              right: $r('app.float.login_padding'),
              bottom: $r('app.float.login_page_padding_bottom')
            });
          };
        }
        .width('100%')
        .height('100%');
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.background'));
    }
    .hideTitleBar(true);
  }
}