/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

import abilityAccessCtrl, { Permissions } from '@ohos.abilityAccessCtrl';
import common from '@ohos.app.ability.common';
import { BusinessError } from '@ohos.base';
import geoLocationManager from '@ohos.geoLocationManager';
import { StyleConstants } from '../commons/basic/constants/StyleConstants';
import { BreakpointConstants } from '../commons/basic/constants/BreakpointConstants';
import { BreakpointSystem } from '../commons/basic/utils/BreakpointSystem';
import { Logger } from '../commons/basic/utils/Logger';
import { RouterMange } from '../commons/router/utils/RouterMange';
import { MinePage } from '../mine/pages/MinePage';
import { SettingsPage } from '../mine/pages/SettingsPage';
import { CredentialsPage } from '../mine/pages/CredentialsPage';
import { AuthenticationPage } from '../mine/pages/AuthenticationPage';
import { SearchPage } from '../tools/components/SearchPage';
import { Service } from '../service/page/Service';
import { ServiceDetail } from '../service/page/ServiceDetail';
import { Insurance } from '../insurance/page/Insurance';
import { PageConstants } from '../constants/PageConstants';
import { buttonInfo, ButtonInfoModel } from '../viewmodel/MainPageData';
import { Home } from '../components/Home';

@Entry
@Component
struct MainPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @StorageLink('currentPageIndex') currentPageIndex: number = 0;
  @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack();
  @Provide('locality') locality: string = '';
  @Provide('bottomRectHeight') bottomRectHeight: number =
    this.getUIContext().px2vp(AppStorage.get<number>('bottomRectHeight'));
  @Provide('topRectHeight') topRectHeight: number =
    this.getUIContext().px2vp(AppStorage.get<number>('topRectHeight'));
  private breakpointSystem = new BreakpointSystem();
  private permissions: Array<Permissions> = ['ohos.permission.APPROXIMATELY_LOCATION'];

  reqPermissionsFromUser(permissions: Array<Permissions>, context: common.UIAbilityContext): void {
    const atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
    // requestPermissionsFromUser会判断权限的授权状态来决定是否唤起弹窗
    atManager.requestPermissionsFromUser(context, permissions).then((data) => {
      const grantStatus: Array<number> = data.authResults;
      if (grantStatus?.length > 0 && grantStatus[0] === 0) {
        // 0 用户授权，可以继续访问目标操作
        const isAvailable = geoLocationManager.isGeocoderAvailable();
        Logger.info(`isGeocoderAvailable: ${isAvailable}`)
        if (!isAvailable) {
          return;
        }
        // 获取本地经纬度
        const requestInfo: geoLocationManager.CurrentLocationRequest = {
          priority: geoLocationManager.LocationRequestPriority.FIRST_FIX,
          scenario: geoLocationManager.LocationRequestScenario.UNSET,
          maxAccuracy: 0
        };
        geoLocationManager.getCurrentLocation(requestInfo).then((result) => {
          Logger.info(`current location: ${JSON.stringify(result)}`)
          const latitude = result?.latitude;
          const longitude = result?.longitude;
          // 根据经纬度获取城市信息
          const reverseGeocodeRequest: geoLocationManager.ReverseGeoCodeRequest = {
            latitude,
            longitude,
            maxItems: 1
          };
          geoLocationManager.getAddressesFromLocation(reverseGeocodeRequest)
            .then((data) => {
              Logger.info(`getAddressesFromLocation data: ${JSON.stringify(data)}`)
              if (data?.length > 0) {
                const locality = data[0].locality as string;
                this.locality = locality.substring(0, locality.length - 1);
              }
            })
            .catch((err: Object) => {
              Logger.info(`getAddressesFromLocation err: ${JSON.stringify(err)}`)
              this.locality = '南京'; // 模拟器不支持定位，测试用
            });
        }).catch((error: number) => {
          Logger.error(`getCurrentLocation error: ${JSON.stringify(error)}`)
        });
      } else {
        // -1用户拒绝授权，提示用户必须授权才能访问当前页面的功能
      }
    }).catch((err: BusinessError) => {
      Logger.error(`Failed to request permissions from user. Code is ${err.code}, message is ${err.message}`)
    })
  }

  aboutToAppear() {
    this.breakpointSystem.register(this.getUIContext());
    const context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
    this.reqPermissionsFromUser(this.permissions, context);
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }

  @Builder
  routerMap(builderName: string, param: object) {
    if (builderName === 'HomeSearch') {
      SearchPage();
    } else if (builderName === 'SettingsPage') {
      SettingsPage();
    } else if (builderName === 'ServiceDetail') {
      ServiceDetail();
    } else if (builderName === 'CredentialsPage') {
      CredentialsPage();
    } else if (builderName === 'AuthenticationPage') {
      AuthenticationPage();
    } else {
      // nothing
    }
  };

  @Builder
  BottomNavigation(button: ButtonInfoModel) {
    Column({ space: PageConstants.BUTTON_SPACE }) {
      Image(this.currentPageIndex === button.index ? button.selectImg : button.img)
        .objectFit(ImageFit.Contain)
        .width($r('app.float.main_image_size'))
        .height($r('app.float.main_image_size'))
      Text(button.title)
        .fontColor(this.currentPageIndex === button.index ? $r('app.color.focus_color') : Color.Black)
        .opacity(this.currentPageIndex === button.index ? StyleConstants.FULL_OPACITY : StyleConstants.SIXTY_OPACITY)
        .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
        .textAlign(TextAlign.Center)
        .fontSize($r('app.float.micro_font_size'))
    }
    .width(StyleConstants.FULL_WIDTH)
    .height(StyleConstants.FULL_HEIGHT)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#fff')
  }

  build() {
    Navigation(RouterMange.entryHapRouter) {
      Column() {
        Tabs({
          barPosition: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? BarPosition.Start :
          BarPosition.End,
          index: this.currentPageIndex,
        }) {
          TabContent() {
            Home()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.HOME_INDEX]))

          TabContent() {
            Column() {
              Insurance()
            }
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.SECURITY_INDEX]))

          TabContent() {
            Service()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.SERVICE_INDEX]))

          TabContent() {
            MinePage()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.PERSONAL_INDEX]))
        }
        .barWidth(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
        $r('app.float.bar_width') : StyleConstants.FULL_WIDTH)
        .barHeight(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
        StyleConstants.SIXTY_HEIGHT : $r('app.float.vp_fifty_six'))
        .vertical(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG)
        .scrollable(false)
        .animationDuration(500)
        .onChange((index: number) => {
          this.currentPageIndex = index;
        })
      }
      .backgroundColor($r('app.color.page_background'))
    }
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .navDestination(this.routerMap)
    .margin({ bottom: this.bottomRectHeight })
  }
}