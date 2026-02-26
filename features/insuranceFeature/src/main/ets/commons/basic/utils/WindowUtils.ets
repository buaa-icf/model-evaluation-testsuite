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

import window from '@ohos.window';
import common from '@ohos.app.ability.common';

export class WindowUtils {
  /**
   * 设置窗口是否为隐私模式
   * @param context
   * @param isFlag
   */
  static setWindowPrivacyModeInPage(context: common.UIAbilityContext, isFlag: boolean) {

    window.getLastWindow(context).then((lastWindow) => {
      lastWindow.setWindowPrivacyMode(isFlag).catch(() => {
        // 设置隐私模式失败时的错误处理逻辑
        console.error("Failed to set window privacy mode");
      });
    }).catch(() => {
      // 获取窗口失败时的错误处理逻辑
      console.error("Failed to get the last window");
    })
  }
}