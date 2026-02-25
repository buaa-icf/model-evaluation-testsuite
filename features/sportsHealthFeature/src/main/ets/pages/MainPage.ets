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

import { notificationManager } from '@kit.NotificationKit';
import { CommonConstants as Const } from '../common/components/CommonConstants';
import { ITaskItem } from '../common/model/TaskInitList';
import { navList as NavList, TabId } from '../common/model/NavItemModel';
import { MineIndex } from '../mine/pages/MinePage';
import { ListDemoOne } from '../run/pages/ListDemoOne';
import PermissionsUtil from '../utils/PermissionsUtil';
import { HomePageDemoOne } from '../first/view/HomePageDemoOne';
import { DiscoveryPage } from '../find/components/DiscoveryPage';
import { SwiperDemo01 } from '../shop/components/SwiperDemo01';
import common from '@ohos.app.ability.common';
import { Logger } from '../common/utils/Logger';


@Styles
function allSize() {
  .width(Const.THOUSANDTH_1000)
  .height(Const.THOUSANDTH_1000);
}

@Entry
@Component
struct MainPage {
  @State currentPage: number = 0;
  taskList3: ITaskItem[] = [];
  @Consume('tabHeight') tabHeight: number;
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  private tabController: TabsController = new TabsController();
  private uiContext: UIContext = this.getUIContext();
  private context: common.UIAbilityContext = this.uiContext.getHostContext() as common.UIAbilityContext;

  aboutToAppear() {
    this.taskList3 =
      (this.uiContext.getRouter().getParams() ? this.uiContext.getRouter().getParams() : []) as ITaskItem[];
    PermissionsUtil.requestPermissions(['ohos.permission.ACTIVITY_MOTION', 'ohos.permission.ACCESS_BLUETOOTH'],
      this.context);
    notificationManager.requestEnableNotification(this.context).then(() => {
    }).catch((err: Error) => {
      Logger.error(err.message);
    });
  }

  @Builder
  TabBuilder(index: number) {
    Column() {
      Image(index === this.currentPage ? NavList[index].iconSelected : NavList[index].icon)
        .width($r('app.float.default_24'))
        .height($r('app.float.default_24'))
        .objectFit(ImageFit.Contain);
      Text(NavList[index].text)
        .fontSize($r('app.float.default_10'))
        .fontWeight(Const.FONT_WEIGHT_500)
        .fontColor(this.currentPage === index ? $r('app.color.blueColor') : $r('app.color.tabTitleColor'))
        .margin({ top: this.topRectHeight });
    }.justifyContent(FlexAlign.Center).allSize();
  }

  build() {
    NavDestination() {
      Tabs({ barPosition: BarPosition.End, controller: this.tabController }) {
        TabContent() {
          HomePageDemoOne();
        }
        .tabBar(this.TabBuilder(TabId.HOME))
        .align(Alignment.Start);

        TabContent() {
          ListDemoOne()
            .borderWidth({ bottom: 1 })
            .borderColor($r('app.color.primaryBgColor'));
        }
        .tabBar(this.TabBuilder(TabId.BODY_LEVEL));

        TabContent() {
          DiscoveryPage()
            .borderWidth({ bottom: 1 })
            .borderColor($r('app.color.primaryBgColor'));
        }
        .tabBar(this.TabBuilder(TabId.HEALTHY_FOOT));

        TabContent() {
          SwiperDemo01()
            .borderWidth({ bottom: 1 })
            .borderColor($r('app.color.primaryBgColor'));
        }
        .tabBar(this.TabBuilder(TabId.ACHIEVEMENT));

        TabContent() {
          MineIndex()
            .borderWidth({ bottom: 1 })
            .borderColor($r('app.color.primaryBgColor'));
        }
        .tabBar(this.TabBuilder(TabId.MINE));

      }
      .scrollable(false)
      .allSize()
      .barWidth(Const.THOUSANDTH_940)
      .barMode(BarMode.Fixed)
      .vertical(false)
      .onChange((index) => {
        this.currentPage = index;
      })
      .barHeight(this.tabHeight);
    }
    .hideTitleBar(true)
    .height('98%');

  }
}

export { MainPage };