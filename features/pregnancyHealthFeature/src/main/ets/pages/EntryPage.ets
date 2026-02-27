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

import { window } from '@kit.ArkUI';
import { FlashScreenPage } from './FlashScreenPage';
import { TabPage } from './TabPage';
import { MessagePage, PostingPage } from '../recommend';
import { UserInfoPage, SettingPage } from '../mine';
import { FriendCircleDetailPage } from '../common';

@Entry
@Component
struct EntryPage {
  @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack(); // 路由信息
  uiContext: UIContext = this.getUIContext();
  context: Context = this.uiContext.getHostContext() as Context;

  // 路由
  @Builder
  PagesMap(name: string) {
    if (name === 'flashScreenPage') { // 闪屏页
      FlashScreenPage()
    } else if (name === 'tabPage') { // tab导航页
      TabPage()
    } else if (name === 'messagePage') { // 消息
      MessagePage()
    } else if (name === 'postingPage') { // 发帖
      PostingPage()
    } else if (name === 'userInfoPage') { // 个人信息
      UserInfoPage();
    } else if (name === 'settingPage') { // 设置
      SettingPage();
    } else if (name === 'detail') { // 详情
      FriendCircleDetailPage()
    }
  }

  aboutToAppear(): void {
    // 获取状态栏、导航条的高度
    window.getLastWindow(this.context).then((windowStage: window.Window) => {
      try {
        let area = windowStage.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM);
        let topHeight = this.uiContext.px2vp(area.topRect.height);
        let bottomArea = windowStage.getWindowAvoidArea(window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR);
        let bottom = this.uiContext.px2vp(bottomArea.bottomRect.height);
        if (topHeight > 0) {
          // 全局存储
          AppStorage.setOrCreate('statusBarHeight', topHeight); // 状态栏高度
          AppStorage.setOrCreate('navigationBarHeight', bottom); // 导航条高度
        }
      } catch (error) {
        console.error('获取窗口区域失败:', error);
      }

    }).catch(() => {
      console.error('获取窗口实例失败');
    });


    if (this.pageInfos === undefined) {
      this.pageInfos = new NavPathStack();
    }
    this.pageInfos.replacePath({ name: 'flashScreenPage' }, false);
  }

  build() {
    Navigation(this.pageInfos) {
    }
    .hideNavBar(true)
    .mode(NavigationMode.Stack)
    .navDestination(this.PagesMap)
  }
}

