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


import { CommonConstants } from '../common/constants/CommonConstants';
import { HomePage } from '../home/pages/HomePage';
import { MinePage } from '../mine/view/MinePage';

@Entry
@Component
struct Index {
  @Provide pageRouter: NavPathStack = new NavPathStack();
  @State currentIndex: number = 0;

  @Builder
  tabBuilder(title: string, targetIndex: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === targetIndex ? selectedImg : normalImg)
        .size({ width: 25, height: 25 });
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#ff0a59f7' : '#99000000');
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center);
  }

  build() {
    Navigation(this.pageRouter) {
      Tabs({ barPosition: BarPosition.End }) {
        TabContent() {
          HomePage();
        }
        .tabBar(this.tabBuilder('首页', 0, $r('app.media.home_selected'), $r('app.media.home')));

        TabContent() {
          MinePage();
        }
        .tabBar(this.tabBuilder('我的', 1, $r('app.media.mine_selected'), $r('app.media.mine')));
      }
      .onChange((index: number) => {
        this.currentIndex = index;
      })
      .scrollable(false)
      .backgroundColor(CommonConstants.BACKGROUND_COLOR)
      .padding({ bottom: 24 });
    }
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .hideBackButton(true);
  }
}