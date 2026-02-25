/*
 *   Copyright (c) 2025 Huawei Device Co., Ltd.
 *   Licensed under the Apache License, Version 2.0 (the "License");
 *   you may not use this file except in compliance with the License.
 *   You may obtain a copy of the License at
 *
 *       http://www.apache.org/licenses/LICENSE-2.0
 *
 *   Unless required by applicable law or agreed to in writing, software
 *   distributed under the License is distributed on an "AS IS" BASIS,
 *   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *   See the License for the specific language governing permissions and
 *   limitations under the License.
 */

import { CommonConstants } from '../constants/CommonConstants'

@Component
export struct SearchInputComp {
  @Prop placeholderText: ResourceStr;

  build() {
    Stack({ alignContent: Alignment.Start }) {
      TextInput({ placeholder: this.placeholderText })
        .placeholderColor(CommonConstants.MAIN_COLOR_LIGHT)
        .placeholderFont({ size: CommonConstants.FONT_SIZE_14 })
        .height(CommonConstants.TEXT_INPUT_HEIGHT)
        .padding({ left: CommonConstants.TEXT_INPUT_HEIGHT })
      Image($r('app.media.search'))
        .width(CommonConstants.SEARCH_ICON_SIZE).height(CommonConstants.SEARCH_ICON_SIZE)
        .margin({ left: CommonConstants.TEXT_INPUT_HEIGHT - CommonConstants.SEARCH_ICON_SIZE })
        .fillColor(CommonConstants.MAIN_COLOR)
    }
    .layoutWeight(1)
  }
}
