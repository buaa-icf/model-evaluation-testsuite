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

import { AegAesCbc } from '@hw-agconnect/petal-aegis';
import { webview } from '@kit.ArkWeb';
import { BuilderNameConstants, RouterNameConstants } from '../../../RouterModule/constants/RouterConstants';
import { buildRouterModel } from '../../../RouterModule/model/RouterModel';
import { RouterModule } from '../../../RouterModule/utils/RouterModule';
import { BusinessError } from '@kit.BasicServicesKit';

@Extend(Text)
function onTextClick(func: Function) {
  .onClick(() => {
    func();
  })
}

@Builder
export function loginBuilder() {
  NavDestination() {
    LoginPage()
  }
  .hideTitleBar(true)
  .hideToolBar(true)
}

@Component
struct LoginPage {
  @State isChinese: boolean = true;
  @State isAgree: boolean = false;
  @State accountInput: string = '';
  @State passwordInput: string = '';
  webCon: WebviewController = new webview.WebviewController;

  build() {
    Flex() {
      Column({ space: 15 }) {
        Column() {
          Image($r('app.media.ic_bottomsheet_close'))
            .width(this.getUIContext().px2vp(40 * 3.5))
            .height(this.getUIContext().px2vp(40 * 3.5))
            .onClick(() => {
              RouterModule.pop(RouterNameConstants.ENTRY_HAP);
              return true;
            })
            .margin({ right: this.getUIContext().px2vp(20 * 3.5) })
        }
        .width('100%')
        .margin({ top: this.getUIContext().px2vp(16 * 3.5) })
        .alignItems(HorizontalAlign.End)

        Image($r('app.media.ic_avatar_outline'))
          .width(this.getUIContext().px2vp(48 * 3.5))
          .height(this.getUIContext().px2vp(48 * 3.5))
          .margin({ top: this.getUIContext().px2vp(20 * 3.5) })
        Text($r('app.string.log_in_account'))
          .fontSize(this.getUIContext().px2vp(24 * 3.5))
          .fontWeight(700)
          .margin({ bottom: this.getUIContext().px2vp(48 * 3.5) })
        TextInput({
          placeholder: wordEnum.loginAcc_CN,
          text: this.accountInput
        })
          .fontSize(this.getUIContext().px2vp(16 * 3.5))
          .fontWeight(400)
          .width(this.getUIContext().px2vp(328 * 3.5))
          .height(this.getUIContext().px2vp(56 * 3.5))
          .backgroundColor(Color.White)
          .onChange((v) => {
            this.accountInput = v;
          })
        TextInput({
          placeholder: wordEnum.loginPassword_CN,
          text: this.passwordInput
        })
          .fontSize(this.getUIContext().px2vp(16 * 3.5))
          .fontWeight(400)
          .width(this.getUIContext().px2vp(328 * 3.5))
          .height(this.getUIContext().px2vp(56 * 3.5))
          .backgroundColor(Color.White)
          .type(InputType.Password)
          .onChange((v) => {
            this.passwordInput = v;
          })
        Column() {
          Text($r('app.string.login_SMS'))
            .fontSize(this.getUIContext().px2vp(16 * 3.5))
            .fontWeight(500)
            .fontColor('#0A59F7')
            .margin({ top: this.getUIContext().px2vp(8 * 3.5), left: this.getUIContext().px2vp(20 * 3.5) })
        }
        .alignItems(HorizontalAlign.Start)
        .width('100%')

        Button($r('app.string.login'))
          .fontSize(this.getUIContext().px2vp(16 * 3.5))
          .fontWeight(500)
          .width(this.getUIContext().px2vp(328 * 3.5))
          .height(this.getUIContext().px2vp(40 * 3.5))
          .borderRadius(this.getUIContext().px2vp(20 * 3.5))
          .margin({ top: this.getUIContext().px2vp(150 * 3.5) })
          .onClick(() => {
            if (this.checkAcc(this.accountInput) && this.checkAcc(this.passwordInput, true)) {
              //登录
              this.login();
            }
          })
          .opacity(this.accountInput&& this.passwordInput ? 1 : 0.5)

        Row() {
          Row({ space: 5 }) {
            Text($r('app.string.register_account'))
              .fontColor('#0A59F7')
              .fontSize(this.getUIContext().px2vp(16 * 3.5))
              .fontWeight(500)
              .onTextClick(() => {
                this.getUIContext().getPromptAction().showToast({
                  message: $r('app.string.toast')
                })
              })
              .margin({ right: this.getUIContext().px2vp(20 * 3.5) })

            Text($r('app.string.forgot_password'))
              .fontColor('#0A59F7')
              .fontSize(this.getUIContext().px2vp(16 * 3.5))
              .fontWeight(500)
              .onTextClick(() => {
                this.getUIContext().getPromptAction().showToast({
                  message: $r('app.string.toast')
                })
              })
          }
        }
        .height('6%')
        .width('100%')
        .justifyContent(FlexAlign.SpaceAround)
      }
      .backgroundColor(Color.Blue)
      .width('100%')
      .height('100%')
      .position({ y: '8%' })
      .backgroundColor('#F0F0F0')
      .borderRadius(this.getUIContext().px2vp(32 * 3.5))
    }
    .width('100%')
    .height('100%')
  }

  /**
   * 检测账号的输入正不正确
   */
  checkAcc(input: string, isPass = false) {
    /*手机号正则*/
    let phoneReg = new RegExp('^[1][3-9]\\d{9}$|^([5|6|9])\\d{7}$|^[0][9]\\d{8}$|^[6]\\d{7}$');
    /*用户名正则*/
    let userNameReg = '';
    /*邮箱正则*/
    let mailBoxReg = '';
    /*证件号正则*/
    let idCardReg = '';

    if (input === '' && isPass === false) {
      this.getUIContext().getPromptAction().showToast({
        message: $r('app.string.toast_account')
      })
      return false;
    } else if (input === '' && isPass === true) {
      this.getUIContext().getPromptAction().showToast({
        message: $r('app.string.toast_password')
      })
      return false;
    }
    return isPass ? true : phoneReg.test(input);
  }

  /**
   * 存储方案的优化
   */
  login() {
    interface LoginInfo {
      isLogin: boolean;
      user?: string; // 可选字段，加密后的用户信息
    }
    let loginInfo: LoginInfo | null | undefined = AppStorage.get('login');
    if (loginInfo) {
      loginInfo.isLogin = true;
    } else {
      loginInfo = { 'isLogin': true };
    }
    loginInfo.user = '';
    /**
     * 文档：加密：https://developer.huawei.com/consumer/cn/doc/AppGallery-connect-References/ohaegaescbcenctext-0000001866096105
     * 文档：解密：https://developer.huawei.com/consumer/cn/doc/AppGallery-connect-References/ohaegaescbcdectext-0000001864013084
     */
    let keyHex = '6a0dfcd29237812bac37a2e94e56a5960495a6864faf5da5ccc39a90ba1dc98a'; //长度16，实际使用时建议使用安全随机数生成，不能硬编码在代码中
    let iv = 'af5f7012d2aa2ae44a9856ced522ba1d'; //长度16，实际使用时建议使用安全随机数生成，不能硬编码在代码中
    AegAesCbc.ohAegAesCbcEncText(this.accountInput, keyHex, iv).then((data: Uint8Array) => {
      if (loginInfo) {
        loginInfo.user= data.toString();
      }
      AppStorage.setAndProp('login', loginInfo)
    }).catch((err: BusinessError) => {
    })
    RouterModule.clear(RouterNameConstants.ENTRY_HAP)
  }
}

enum wordEnum {
  loginAcc_CN = '手机号/邮件地址/账号名',
  loginPassword_CN = '密码',
}

const builderName: string = BuilderNameConstants.loginPage;
if (!RouterModule.getBuilder(builderName)) {
  const builder: WrappedBuilder<[object]> = wrapBuilder(loginBuilder);
  RouterModule.registerBuilder(builderName, builder);
}
