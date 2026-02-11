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

import router from '@ohos.router';
import {Logger} from '../utils/Logger';
import { StyleConstants } from '../constants/StyleConstants';
import { PageConstants } from '../constants/PageConstants';

@Entry
@Component
struct SplashPage {
  private timeOutId: number = 0;

  build() {
    Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {

      Column() {
        Text($r('app.string.splash_title'))
          .fontColor('#fff')
          .fontSize(40)
          .letterSpacing(PageConstants.LETTER_SPACE)
          .margin({ top: 200 })
          .fontWeight('bold')

        Row({space:16}) {
          Divider().color(Color.White).height(1).width(40)
          Text($r('app.string.splash_des'))
            .fontColor('#fff')
            .fontSize('20fp')
            .fontWeight('regular')
          Divider().color(Color.White).height(1).width(40)
        }
        .margin({ top: 15 , right:16 })
      }
      .flexGrow(1)

      Text($r('app.string.splash_platform'))
        .fontColor('#fff')
        .fontSize('16fp')
        .margin({ bottom: 33 })
    }
    .height(StyleConstants.FULL_HEIGHT)
    .width(StyleConstants.FULL_WIDTH)
    .backgroundColor($r('app.color.focus_color'))
  }

  aboutToAppear() {
    this.timeOutId = setTimeout(() => {
      this.getUIContext().getRouter().replaceUrl({ url: 'pages/LoginPage' })
        .catch((err: Error) => {
          Logger.error(JSON.stringify(err));
        })
    }, PageConstants.DELAY_TIME);
  }

  aboutToDisappear() {
    clearTimeout(this.timeOutId);
  }
}