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
@Entry
@Component
export struct PhonePage {
  @Consume('pageStack') pageStack: NavPathStack;
  private uiContext: UIContext = this.getUIContext();

  build() {
    NavDestination() {
      Column({ space: 60 }) {
        Column({ space: 10 }) {
          Text('199****3322')
            .fontSize('30fp');
          Text('认证服务')
            .fontColor(Color.Gray);
        }
        .margin({ top: '60vp', bottom: '30vp' });

        Column() {
          Button('本机号码一键登录')
            .width('80%')
            .onClick(() => {
              this.uiContext.getRouter().pushUrl({
                url: 'pages/MainPage'
              });
            });
        };
      }
      .width('100%')
      .height('100%');
    }
    .hideTitleBar(true);
  }
}