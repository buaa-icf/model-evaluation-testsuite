/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import { common } from '@kit.AbilityKit';
import dataPreferences from '@ohos.data.preferences';
import { BreakpointSystem } from '../common/utils/BreakpointSystem';
import { StyleConstants } from '../common/constants/StyleConstants';
import { PageConstants } from '../constants/PageConstants';
import { CommonConstants } from '../constants/CommonConstants';
import { CustomDialogComponent } from '../components/CustomDialogComponent';
import { preferencesUtil } from '../utils/PreferencesUtil';
import { GlobalContext } from '../utils/GlobalContext';

@Entry
@Component
struct SplashPage {
  private breakpointSystem = new BreakpointSystem();
  private timeOutId: number = 0;
  private uiContext = this.getUIContext();
  private context = this.uiContext.getHostContext() as common.UIAbilityContext;
  private isJumpToAdvertising: boolean = false;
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

  onCancel() {
    this.context?.terminateSelf();
  }

  onConfirm() {
    this.saveIsPrivacy();
    this.jumpToAdvertisingPage();
  }

  saveIsPrivacy() {
    preferencesUtil.putPreferencesValue(CommonConstants.PREFERENCES_FILE_NAME,
      CommonConstants.PREFERENCES_KEY_PRIVACY, false)
  }

  jumpToAdvertisingPage() {
    this.timeOutId = setTimeout(() => {
      this.isJumpToAdvertising = true;
      this.uiContext.getRouter().pushUrl({
        url: PageConstants.MAIN_PAGE_URL
      })
    }, PageConstants.DELAY_TIME);
  }

  build() {
    Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center }) {
      Column() {
        Image($r('app.media.splash_bg'))
          .height(StyleConstants.FULL_HEIGHT)
          .width(StyleConstants.FULL_WIDTH)
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .flexGrow(1)
    }
    .height(StyleConstants.FULL_HEIGHT)
    .width(StyleConstants.FULL_WIDTH)
    .backgroundColor($r('app.color.page_background'))
  }

  aboutToAppear() {
    this.breakpointSystem.register(this.getUIContext());
  }

  onPageShow() {
    preferencesUtil.getPreferencesValue(CommonConstants.PREFERENCES_FILE_NAME,
      CommonConstants.PREFERENCES_KEY_PRIVACY, true)
      .then((value: dataPreferences.ValueType | undefined) => {
        if (value) {
          //若是从隐私页面返回isJumpPrivacy为false，需要打开弹窗
          let isJumpPrivacy: boolean = (GlobalContext.getContext().getObject('isJumpPrivacy') as boolean) ?? false;
          if (!isJumpPrivacy) {
            this.dialogController.open();
          }
        } else {
          this.jumpToAdvertisingPage();
        }
      });
  }

  onPageHide() {
    if (this.isJumpToAdvertising) {
      this.uiContext.getRouter().clear();
    }
    GlobalContext.getContext().setObject('isJumpPrivacy', true);
    clearTimeout(this.timeOutId);
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }
}