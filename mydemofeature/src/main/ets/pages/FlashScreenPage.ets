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

import { CommonConstants } from '@ohos/common/Index';
import { Constants } from '../constants/Constants';

@Component
export struct FlashScreenPage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State time: number = 5;
  intervalId: number = 0;

  jumpToTabPage() {
    this.pageInfos.replacePath({ name: 'tabPage' }, false);
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.TopEnd }) {
        Image($r('app.media.ic_product01'))
          .width(CommonConstants.FULL_WIDTH)
          .height(CommonConstants.FULL_HEIGHT)
        Text(`跳过 ${this.time}`)
          .fontSize(CommonConstants.FONT_SIZE_12)
          .padding({ left: CommonConstants.PADDING, right: CommonConstants.PADDING })
          .fontColor(CommonConstants.WHITE_COLOR)
          .backgroundColor('#4d000000')
          .height(Constants.SKIP_HEIGHT)
          .borderRadius(Constants.SKIP_HEIGHT / 2)
          .margin({
            top: this.statusBarHeight + CommonConstants.PADDING,
            right: CommonConstants.PADDING
          })
          .onClick(() => {
            this.jumpToTabPage();
          })
      }
    }
    .hideTitleBar(true)
    .onReady(()=>{
      this.intervalId = setInterval(() => {
        if (this.time > 0) {
          this.time--;
        } else {
          this.jumpToTabPage();
        }
      }, 1000)
    })
    .onHidden(()=>{
      clearInterval(this.intervalId);
    })
  }
}
