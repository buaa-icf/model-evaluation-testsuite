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
export struct ToggleComp {
  @State isMenses: boolean = false;
  uiContext : UIContext = this.getUIContext();

  build() {
    Stack({ alignContent: Alignment.Start }) {
      Row()
        .width(CommonConstants.TOGGLE_SIZE)
        .height(CommonConstants.TOGGLE_SIZE)
        .backgroundColor(CommonConstants.MAIN_COLOR)
        .animation({ duration: CommonConstants.ANIMATION_DURATION })
        .position({ x: this.isMenses ? 0 : CommonConstants.TOGGLE_SIZE })
        .borderRadius(CommonConstants.TOGGLE_SIZE / 2)
      Row() {
        Text('是')
          .fontSize(CommonConstants.FONT_SIZE_14)
          .width(CommonConstants.TOGGLE_SIZE)
          .height(CommonConstants.TOGGLE_SIZE)
          .textAlign(TextAlign.Center)
          .fontColor(CommonConstants.WHITE_COLOR)
        Text('否')
          .fontSize(CommonConstants.FONT_SIZE_14)
          .width(CommonConstants.TOGGLE_SIZE)
          .height(CommonConstants.TOGGLE_SIZE)
          .textAlign(TextAlign.Center)
          .fontColor(CommonConstants.WHITE_COLOR)
      }
    }
    .clip(true)
    .borderRadius(CommonConstants.TOGGLE_SIZE / 2)
    .backgroundColor('#dddddd')
    .onClick(() => {
      this.uiContext.animateTo({ duration: CommonConstants.ANIMATION_DURATION / 2 }, () => {
        this.isMenses = !this.isMenses;
      })
    })
  }
}