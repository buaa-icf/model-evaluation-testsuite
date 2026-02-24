/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import web_webview from '@ohos.web.webview';
import BusinessConstants from '../common/BusinessConstants';
import { NavInfo } from '../common/NavInfo';

@Component
export struct WebPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  controller: web_webview.WebviewController = new web_webview.WebviewController();
  @State imageWH: number = 24;
  @State params: NavInfo = new NavInfo('详情', '');
  @State title: string = '详情';

  @Builder
  NavDestinationHeaderBuilder() {
    Stack({ alignContent: Alignment.Top }) {
      //状态栏颜色
      Row() {
      }
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
      .width('100%')
      .height((AppStorage.get('statusHeight')))
      .backgroundColor(Color.Black);

      Row() {
        Image($r('app.media.arrow'))
          .width(this.imageWH)
          .height(this.imageWH)
          .fillColor(Color.White)
          .rotate({
            x: 0,
            y: 0,
            z: 1,
            centerX: '50%',
            centerY: '50%',
            angle: 180
          })
          .onClick(() => {
            this.pageInfos.pop();
          });
        Text(this.title)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .fontColor(Color.White);
      }
      .backgroundColor(Color.Black)
      .zIndex(100)
      .padding({
        left: 10,
        right: 10
      })
      .justifyContent(FlexAlign.SpaceBetween)
      .height(44)
      .width(BusinessConstants.FULL_WIDTH);
    };
  }

  build() {
    NavDestination() {
      Column() {
        this.NavDestinationHeaderBuilder();
        Web({ src: '', controller: this.controller }) // https://developer.huawei.com/
          .domStorageAccess(true)
          .width('100%')
          .layoutWeight(1);
      }
      .width('100%')
      .height('100%');
    }
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      try {
        this.params = (ctx?.pathInfo?.param as NavInfo);
        this.title = JSON.parse(this.params.params).title;
      } catch (e) {
      }
    });
  }
}