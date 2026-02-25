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

import { common } from '@kit.AbilityKit';
import dataPreferences from '@ohos.data.preferences';
import { AddDeviceDemoOne } from '../common/page/AddDeviceDemoOne';
import { CommonConstants } from '../common/components/CommonConstants';
import { MyDeviceOne } from '../common/page/MyDeviceOne';
import { GlobalContext } from '../common/utils/GlobalContext';

import { LoginPage } from './LoginPage';
import { PhonePage } from './PhonePage';
import { MainPage } from './MainPage';
import { HealthReport } from '../mine/pages/HealthReport';
import { HeartMonitoring } from '../mine/pages/HeartMonitoring';
import { MessagePage } from '../mine/pages/MessagePage';
import { SetPage } from '../mine/pages/SetPage';
import { MyselfPage } from '../mine/pages/MyselfPage';
import { CommonNew } from '../mine/pages/CommonNew';
import { SecretPage } from './SecretPage';
import { DeviceListPageOne } from '../weightScale/view/DeviceListPageOne';
import { CustomDialogComponent } from '../first/view/CustomDialogComponent';
import { ChangeIphone } from './ChangeIphone';
import { VerifyPage } from './VerifyPage';
import preferencesUtil from '../utils/PreferencesUtil';


@Entry
@Component
struct LauncherPage {
  @Provide('pageStack') pageStack: NavPathStack = new NavPathStack();
  @Provide('tabHeight') tabHeight: number = 40;
  @State isHideNavBar: boolean = false;
  dialogController: CustomDialogController = new CustomDialogController({
    builder: CustomDialogComponent(
      {
        cancel: () => {
          this.onCancel();
        },
        confirm: () => {
          this.onConfirm();
        }
      }),
    alignment: DialogAlignment.Bottom,
    offset: { dx: 0, dy: CommonConstants.DIALOG_CONTROLLER_DY_OFFSET },
    customStyle: true,
    autoCancel: false
  });
  private uiContext: UIContext = this.getUIContext();
  private context: common.UIAbilityContext = this.uiContext.getHostContext() as common.UIAbilityContext;
  private timerId: number = 0;
  private isJumpToAdvertising: boolean = false;

  onPageShow() {
    preferencesUtil.getPreferencesValue(CommonConstants.PREFERENCES_FILE_NAME, CommonConstants.PREFERENCES_KEY_PRIVACY,
      true)
      .then((value: dataPreferences.ValueType | undefined) => {
        if (value) {
          let isJumpPrivacy: boolean = (GlobalContext.getContext().getObject('isJumpPrivacy') as boolean) ?? false;
          if (!isJumpPrivacy) {
            this.dialogController.open();
          }
        } else {
          this.jumpToAdvertisingPage();
        }
      });
  }

  @Builder
  pageMap(name: string) {
    if (name === 'MyDeviceOne') {
      MyDeviceOne();
    } else if (name === 'AddDeviceDemoOne') {
      AddDeviceDemoOne();
    } else if (name === 'LoginPage') {
      LoginPage();
    } else if (name === 'PhonePage') {
      PhonePage();
    } else if (name === 'MainPage') {
      MainPage();
    } else if (name === 'SetPage') {
      SetPage();
    } else if (name === 'MessagePage') {
      MessagePage();
    } else if (name === 'MyselfPage') {
      MyselfPage();
    } else if (name === 'CommonNew') {
      CommonNew();
    } else if (name === 'SecretPage') {
      SecretPage();
    } else if (name === 'HealthReport') {
      HealthReport();
    } else if (name === 'HeartMonitoring') {
      HeartMonitoring();
    } else if (name === 'DeviceListPageOne') {
      DeviceListPageOne();
    } else if (name === 'ChangeIphone') {
      ChangeIphone();
    } else if (name === 'VerifyPage') {
      VerifyPage();
    }
  }

  onCancel() {
    this.context?.terminateSelf();
  }

  onConfirm() {
    this.saveIsPrivacy();
    this.jumpToAdvertisingPage();
  }

  saveIsPrivacy() {
    preferencesUtil.putPreferencesValue(CommonConstants.PREFERENCES_FILE_NAME, CommonConstants.PREFERENCES_KEY_PRIVACY,
      false);
  }

  jumpToAdvertisingPage() {
    if (!this.isHideNavBar) {
      this.timerId = setTimeout(() => {
        this.isJumpToAdvertising = true;
        this.isHideNavBar = true;
        this.pageStack.pushPathByName('LoginPage', null);
      }, CommonConstants.LAUNCHER_DELAY_TIME);
    }
  }

  onPageHide() {
    if (this.isJumpToAdvertising) {
      this.uiContext.getRouter().clear();
    }
    clearTimeout(this.timerId);
  }

  build() {
    Navigation(this.pageStack) {
      Stack() {
        Image($r('app.media.ic_launcher_background'))
          .width(CommonConstants.FULL_WIDTH)
          .height(CommonConstants.FULL_HEIGHT);
      };
    }
    .navDestination(this.pageMap)
    .hideToolBar(true)
    .hideTitleBar(true)
    .hideNavBar(this.isHideNavBar);
  }
}