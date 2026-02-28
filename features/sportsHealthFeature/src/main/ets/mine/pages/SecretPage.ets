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

import web_webview from '@ohos.web.webview';

@Component
export struct SecretPage {
  controller: web_webview.WebviewController = new web_webview.WebviewController();
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column() {
        Web({ src: $rawfile('index.html'), controller: this.controller })
          .width('100%')
          .height('100%');
      }
      .width('100%')
      .height('100%');
    }
    .padding({ top: this.topRectHeight })
    .title('用户隐私数据清单');
  }
}
