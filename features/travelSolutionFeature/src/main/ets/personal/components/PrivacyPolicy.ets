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

import web_webview from '@ohos.web.webview';

@Builder
export function GlobalLeftTitle(tex: string, pageStack: NavPathStack) {
  Column() {
    Flex({ direction: FlexDirection.Row }) {
      Image($r('app.media.ic_back'))
        .height('10%')
        .aspectRatio(1)
        .width('10%')
        .onClick(() => {
          pageStack.pop();
        })

      Flex({ justifyContent: FlexAlign.Start }) {
        Text(tex)
          .fontSize(20)
      }

    }
    .height('24vp')
    .width('100%')
    .margin({ bottom: '18vp' })
  }
  .width('100%')
  .padding({ top: '12vp', bottom: '12vp', left: '8' })
}

@Component
export struct PrivacyPolicy {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  controller: web_webview.WebviewController = new web_webview.WebviewController();

  build() {
    NavDestination() {
      Column({ space: 10 }) {
        GlobalLeftTitle('隐私协议', this.pageStack)


        Flex() {
          Web({ src: $rawfile('userIndex.html'), controller: this.controller })
            .layoutWeight(1)
            .backgroundColor(Color.Grey)
        }
        .width('100%')
        .height('100%')
      }
      .width('100%')
      .height('100%')
      .padding({ top: this.topRectHeight })
    }.hideTitleBar(true)
  }
}
