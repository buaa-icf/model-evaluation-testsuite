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

import { MineConfigItem, mineConfigs } from '../model/MineConfig';
import { scanBarcode, scanCore } from '@kit.ScanKit';
import { Logger } from '../../common_utils/utils/Logger';
import { PreferenceUtil } from '../../common_utils/utils/PreferenceUtil';
import { BusinessError } from '@kit.BasicServicesKit';
import { getShopByName } from '../../feature_map/model/ShopModelData';
import { AnimatedMap } from '../../router_manage/commons/AnimateMap';
import { NavRouterMap } from '../../router_manage/commons/NavRouterMap';
import { NavStackMap } from '../../router_manage/commons/NavStackMap';
import { RouterModule } from '../../router_manage/models/RouterModule';
import { authentication } from '@kit.AccountKit';
import { util } from '@kit.ArkTS';

@Component
export struct MineComponent {
  topRectHeight: string = AppStorage.get<number>('topRectHeight') + 'px';
  @LocalStorageLink('chooseShop') chooseShop: string = '';
  @StorageLink('selectedIndex') selectedIndex: number = 0;
  @State isLogin: boolean = false;

  build() {
    Column() {
      Row() {
        Text('会员中心').fontWeight(600).fontSize(18).alignSelf(ItemAlign.Start).margin({ left: 15, top: 20 });
      }.justifyContent(FlexAlign.Start).width('100%').height(50);

      Row() {
        Image($r('app.media.ic_home_header')).width(40);
        Text(this.isLogin ? '已登陆' : '华为用户').fontSize(18).margin({ left: 10 });
      }
      .justifyContent(FlexAlign.Start)
      .width('95%')
      .height(60)
      .commonStyle()
      .onClick(() => {
        if (!this.isLogin) {
          this.login();
        }
      });

      Column() {
        ForEach(mineConfigs, (item: MineConfigItem, index: number) => {
          // 我的，单条
          Row() {
            Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
              Row() {
                Image(item.img).width(20).height(20).margin({ left: 8, right: 8 });
                Text(item.title).fontSize(16);
              };

              Image($r('app.media.ic_public_arrow_right')).width(20).height(20);
            }.padding({ top: 16, bottom: 16 });
          }.onClick(() => {
            if (index === 1) {
              // 定义扫码参数options
              this.scanToShop();
            }
          });
        }, (item: MineConfigItem) => JSON.stringify(item.index));
      }
      .commonStyle().width('95%');
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.system_bg_white'))
    .padding({ top: this.topRectHeight });
  }

  private login() {
    // 创建登录请求，并设置参数
    let loginRequest = new authentication.HuaweiIDProvider().createLoginWithHuaweiIDRequest();
    // false表示静默登录
    loginRequest.forceLogin = false;
    // 用于防跨站点请求伪造
    loginRequest.state = util.generateRandomUUID();
    // 执行登录请求
    try {
      let controller = new authentication.AuthenticationController();
      controller.executeRequest(loginRequest).then((response: authentication.LoginWithHuaweiIDResponse) => {
        let loginWithHuaweiIDResponse = response as authentication.LoginWithHuaweiIDResponse;
        let state = loginWithHuaweiIDResponse.state;
        if (state !== undefined && loginRequest.state !== state) {
          Logger.error(`Failed to login. The state is different, response state: ${state}`);
          return;
        }
        Logger.info('Succeeded in logging in.');
        let loginWithHuaweiIDCredential = loginWithHuaweiIDResponse.data!;
        let code = loginWithHuaweiIDCredential.authorizationCode;
        let idToken = loginWithHuaweiIDCredential.idToken;
        let openID = loginWithHuaweiIDCredential.openID;
        let unionID = loginWithHuaweiIDCredential.unionID;
        // 开发者处理code, idToken, openID, unionID
        this.isLogin = true;
      }).catch((error: BusinessError) => {
        Logger.error('Failed to login, errorCode=%{public}s, errorMsg=%{public}s', error.code.toString(),
          error.message);
      });
    } catch (error) {
      Logger.error('Failed to login, errorCode=%{public}s, errorMsg=%{public}s', error.code.toString(), error.message);
    }
  }

  @Styles
  commonStyle() {
    .backgroundColor(Color.White)
    .borderRadius(24)
    .padding({ left: 16, right: 16 })
    .margin({
      top: 20
    });
  }

  private scanToShop() {
    let options: scanBarcode.ScanOptions = {
      scanTypes: [scanCore.ScanType.ALL],
      enableMultiMode: true,
      enableAlbum: true
    };
    try {
      // 可调用getContext接口获取当前页面关联的UIAbilityContext
      scanBarcode.startScanForResult(this.getUIContext().getHostContext() as Context, options)
        .then((result: scanBarcode.ScanResult) => {
          // 解析码值结果跳转应用服务页
          let shopDetail = getShopByName(result.originalValue);
          if (shopDetail !== undefined) {
            this.chooseShop = shopDetail.name;
            // 跳转订单页
            this.selectedIndex = 1;
            RouterModule.push({
              stackName: NavStackMap.MAIN_STACK,
              url: NavRouterMap.PAGE_MAIN,
              animateSwitch: AnimatedMap.ON,
            });
            PreferenceUtil.showToastMessage('跳转店铺成功:' + result.originalValue, this.getUIContext());
          } else {
            PreferenceUtil.showToastMessage('未知店铺，无法识别:' + result.originalValue, this.getUIContext());
          }
          Logger.info(`Succeeded in getting ScanResult by promise with options, result is ${JSON.stringify(result)}`);
        })
        .catch((error: BusinessError) => {
          Logger.error(`Failed to get ScanResult by promise with options. Code:${error.code}, message: ${error.message}`);
        });
    } catch (error) {
      Logger.error(`Failed to start the scanning service. Code:${error.code}, message: ${error.message}`);
    }
  }
}