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

import common from '@ohos.app.ability.common'
import { WindowUtils } from '../commons/basic/utils/WindowUtils'
import { LoginComponent } from '../account/components/LoginComponent'

@Entry
@Component
struct LoginPage {
  onPageShow() {
    /**
     * 设置隐私模式
     */
    WindowUtils.setWindowPrivacyModeInPage(this.getUIContext().getHostContext() as common.UIAbilityContext, true);
  }

  onPageHide() {
    /**
     * 取消隐私模式
     */
    WindowUtils.setWindowPrivacyModeInPage(this.getUIContext().getHostContext() as common.UIAbilityContext, false);
  }

  build() {
    Column() {
      LoginComponent()
    }
  }
}