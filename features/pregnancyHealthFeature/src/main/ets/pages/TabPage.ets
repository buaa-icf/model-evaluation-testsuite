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

import { CommonConstants, dropPositingPage } from '../common/Index';
import { Constants } from '../constants/Constants';
import { RecommendPage } from '../recommend/pages/RecommendPage';
import { CloudCircle } from '../cloudCircle/pages/CloudCircle';
import { MinePage } from '../mine/pages/MinePage';
import { RecordPage } from '../record/pages/RecordPage';

@Component
export struct TabPage {
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;
  @StorageProp('navigationBarHeight') navigationBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State currentTabIndex: number = 0;
  uiContext: UIContext = this.getUIContext();
  context: Context = this.uiContext.getHostContext() as Context;

  @Builder
  BuildTabs(icon: ResourceStr, title: ResourceStr, index: number) {
    Column({ space: CommonConstants.PADDING / 2 }) {
      Image(icon)
        .width(Constants.TAB_ICON_WIDTH)
        .height(Constants.TAB_ICON_HEIGHT)
        .fillColor(this.currentTabIndex === index ? CommonConstants.MAIN_COLOR : '#000000')
      Text(title)
        .fontSize(CommonConstants.FONT_SIZE_12)
        .fontWeight(FontWeight.Regular)
        .fontColor(this.currentTabIndex === index ? CommonConstants.MAIN_COLOR : '#000000')
    }
    .padding({ bottom: this.navigationBarHeight })
  }

  build() {
    NavDestination() {
      GridRow({
        breakpoints: { value: CommonConstants.BREAK_POINTS_VALUE, reference: BreakpointsReference.WindowSize },
        columns: { sm: CommonConstants.COLUMN_SM, md: CommonConstants.COLUMN_MD, lg: CommonConstants.COLUMN_LG }
      }) {
        GridCol({
          span: { sm: CommonConstants.COLUMN_SM, md: CommonConstants.COLUMN_MD, lg: CommonConstants.COLUMN_LG }
        }) {
          Stack({ alignContent: Alignment.BottomEnd }) {
            Tabs({
              barPosition: this.breakPoint === CommonConstants.BREAK_POINT_LG ? BarPosition.Start : BarPosition.End,
              index: this.currentTabIndex
            }) {
              TabContent() {
                RecommendPage()
              }.tabBar(this.BuildTabs($r('app.media.home'), '主页', 0))

              TabContent() {
                RecordPage()
              }.tabBar(this.BuildTabs($r('app.media.calendar_month'), '记录', 1))

              TabContent() {
                CloudCircle()
              }.tabBar(this.BuildTabs($r('app.media.cloud_circle'), '社圈', 2))

              TabContent() {
                MinePage()
              }.tabBar(this.BuildTabs($r('app.media.mine'), '我的', 3))
            }
            .vertical(this.breakPoint === CommonConstants.BREAK_POINT_LG)
            .scrollable(false)
            .barWidth(this.breakPoint === CommonConstants.BREAK_POINT_LG ? CommonConstants.TAB_BAR_L_WIDTH :
            Constants.TAB_BAR_M_WIDTH)
            .barHeight(this.breakPoint === CommonConstants.BREAK_POINT_LG ? Constants.TAB_BAR_L_HEIGHT :
              (Constants.TAB_BAR_M_HEIGHT + this.navigationBarHeight))
            .backgroundColor(CommonConstants.MAIN_BACKGROUND_COLOR)
            .barBackgroundColor(CommonConstants.WHITE_COLOR)
            .divider({ strokeWidth: Constants.TAB_DIVIDER_WIDTH, color: CommonConstants.MAIN_COLOR })
            .onChange((index: number) => {
              this.currentTabIndex = index;
            })

            if (this.currentTabIndex === 0 || this.currentTabIndex == 2) {
              Row() {
                Image($r('app.media.edit'))
                  .width(Constants.POSTING_CIRCLE_ICON)
                  .fillColor(CommonConstants.WHITE_COLOR)
              }
              .width(Constants.POSTING_CIRCLE)
              .height(Constants.POSTING_CIRCLE)
              .borderRadius(Constants.POSTING_CIRCLE / 2)
              .backgroundColor(CommonConstants.MAIN_COLOR)
              .justifyContent(FlexAlign.Center)
              .margin({ right: CommonConstants.PADDING * 2, bottom: 100 })
              .onClick(() => {
                dropPositingPage(this.context, this.pageInfos);
              })
            }
          }
        }
      }
      .onBreakpointChange((breakpoints: string) => {
        this.breakPoint = breakpoints;
      })
    }
    .hideTitleBar(true)
  }
}





