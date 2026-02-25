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

import { TABINFO } from '../model/TabBarData';
import { TabBarDataType } from '../model/DataType';
import { HomePage } from '../home/pages/HomePage'
import { BuilderNameConstants, RouterNameConstants } from '../RouterModule/constants/RouterConstants';
import { buildRouterModel } from '../RouterModule/model/RouterModel';
import { RouterModule } from '../RouterModule/utils/RouterModule';
import { OfficePage } from '../office/page/Office';
import { MessagePage } from '../message/pages/MessagePage';
import { MyPage } from '../mine/page/MyPage';
import { hilog } from '@kit.PerformanceAnalysisKit';


@Builder
export function TabViewBuilder() {
  NavDestination() {
    TabView();
  }.hideTitleBar(true)
}

@Entry
@Component
export struct TabView {
  @StorageProp('bottomRectHeight') bottomRectHeight: number = 0;
  @Provide selectedIndex: number = 0; // 初始化被选定的tabBar下标
  private pageStack: NavPathStack = new NavPathStack();
  @State iconOffset: number = 0
  private controller: TabsController = new TabsController(); // 初始化Tab控制器

  aboutToAppear(): void {
    if (!this.pageStack) {
      this.pageStack = new NavPathStack();
    }
    RouterModule.createRouter(RouterNameConstants.ENTRY_HAP, this.pageStack);
  }

  @Builder
  routerMap(builderName: string, param: object) {
    RouterModule.getBuilder(builderName).builder(param);
  };

  build() {
    Column() {
      Navigation(this.pageStack) {
        Tabs({ index: this.selectedIndex, barPosition: BarPosition.End, controller: this.controller }) {
          // 首页模块
          TabContent() {
            Column() {
              HomePage({
                homePageStack: this.pageStack
              })
            }
          }

          // 办事模块
          TabContent() {
            Column() {
              OfficePage()
            }
          }

          // 互动模块
          TabContent() {
            MessagePage()
          }

          // 我的模块
          TabContent() {
            MyPage();
          }
        }
        .vertical(false)
        .scrollable(false)
        .layoutWeight(1)
        .barHeight($r('app.integer.custom_tab_common_size_0'))
        .barBackgroundColor('#F1F3F5')
        .onChange((index: number) => {
          if (index != 3) {
            this.selectedIndex = index;
          }
        })

        // 自定义TabBar组件
        CustomTabBar({ selectedIndex: $selectedIndex })
          .padding({ bottom: this.getUIContext().px2vp(this.bottomRectHeight) })
      }
      .hideTitleBar(true)
      .navDestination(this.routerMap)
    }
    .width('100%')
    .height('100%')

  }

  @Builder
  customTabbar(tabIndex: number) {
    TabItem({
      tabBarIndex: tabIndex,
      selectedIndex: $selectedIndex,
    })
  }
}

@Component
struct CustomTabBar {
  @Link selectedIndex: number; // 初始化被选定的tabBar下标
  @State iconOffset: number = 0; // 初始化tabBar图片的偏移量

  build() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceAround, alignItems: ItemAlign.Center }) {
      // 数据量比较少的情况下推荐使用ForEach，遇到数据量比较多的场景，如列表场景、瀑布流场景等，推荐使用LazyForEach(https://docs.openharmony.cn/pages/v4.0/zh-cn/application-dev/quick-start/arkts-rendering-control-lazyforeach.md/)
      ForEach(TABINFO, (item: TabBarDataType, tabIndex: number) => {
        // 单独一个TabBar组件
        TabItem({
          tabBarIndex: tabIndex,
          selectedIndex: $selectedIndex,
        })
      })
    }
    .height($r('app.integer.custom_tab_height_size'))
  }
}

@Component
struct TabItem {
  @Prop tabBarIndex: number; // tabBar下标
  @Link selectedIndex: number; // 初始化被选定的tabBar下标

  build() {
    Column({ space: 2 }) {
      Image(this.selectedIndex === this.tabBarIndex ? TABINFO[this.tabBarIndex].selectedIcon :
      TABINFO[this.tabBarIndex].defaultIcon)// TODO：知识点：使用interpolation属性对图片进行插值，使图片显示得更清晰
        .interpolation(ImageInterpolation.High)
        .width(24)
        .height(24)
      Text(TABINFO[this.tabBarIndex].title)
        .fontSize(10)
        .fontWeight(500)
        .fontColor(this.selectedIndex === this.tabBarIndex ? $r('app.color.custom_tab_selected_text_color') :
          'rgba(0, 0, 0, 0.6)')
        .height(14)
    }
    .width($r('app.integer.custom_tab_height_size'))
    .onClick(() => {
      // 更新被选中的tabBar下标
      if (this.tabBarIndex == 3) {
        interface LoginInfo {
          isLogin: boolean;
          user?: string; // 可选字段，加密后的用户信息
        }
        let loginInfo: LoginInfo | null | undefined = AppStorage.get('login');
        let isLogin = loginInfo ? loginInfo.isLogin as boolean : false;
        if (!isLogin) {
          hilog.info(0x0000, 'ccTest isLogin=false', this.selectedIndex + '')
          buildRouterModel(RouterNameConstants.ENTRY_HAP, BuilderNameConstants.loginPage)
        } else {
          this.selectedIndex = this.tabBarIndex;
        }
      } else {
        this.selectedIndex = this.tabBarIndex;
      }
    })
  }
}


