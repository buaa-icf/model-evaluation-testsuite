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

import { CommonConstants, NavItemComp, NavData } from '../../common/Index';
import { UserData, UserDataInterface } from '../model/UserModel';
import { Constants } from '../constants/Constants';

@Component
export struct MinePage {
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  userData: UserDataInterface = UserData;
  navList: NavData[] = [
    { image: $r('app.media.event_available'), title: '经期设置', secondTitle: '周期31天，经期7天' },
    { image: $r('app.media.account_circle'), title: '个人主页' },
    { image: $r('app.media.list_alt'), title: '订单' },
    { image: $r('app.media.account_balance_wallet'), title: '钱包' },
    { image: $r('app.media.kid_star'), title: '收藏' },
    { image: $r('app.media.settings'), title: '系统设置' }
  ];
  discoverList: NavData[] = [
    { image: $r('app.media.daily_attendance'), title: '每日签到' },
    { image: $r('app.media.doctor'), title: '问医生' },
    { image: $r('app.media.social_circle'), title: '社圈' },
    { image: $r('app.media.be_pregnant'), title: '好孕来' },
    { image: $r('app.media.health_encyclopedia'), title: '健康百科' },
    { image: $r('app.media.sleep_monitoring'), title: '睡眠监测' },
    { image: $r('app.media.babysitters'), title: '找育儿嫂' },
    { image: $r('app.media.childhood_education'), title: '儿童教育' },
    { image: $r('app.media.postpartum_recovery'), title: '产后康复' },
    { image: $r('app.media.more_services'), title: '更多服务' }
  ];

  build() {
    List() {
      ListItem() {
        Column({ space: CommonConstants.PADDING }) {
          Row({ space: CommonConstants.PADDING }) {
            Image(this.userData.userHeadPortrait)
              .width(40)
            Column({ space: CommonConstants.PADDING / 2 }) {
              Text(this.userData.userName)
                .fontWeight(CommonConstants.FONT_WEIGHT_SEVEN)
                .fontColor(CommonConstants.MAIN_COLOR)
              Text(`年龄：${this.userData.age}岁`)
                .fontSize(CommonConstants.FONT_SIZE_12)
                .fontColor(CommonConstants.MAIN_COLOR)
            }
            .alignItems(HorizontalAlign.Start)
          }
          .onClick(() => {
            this.pageInfos.pushPath({ name: 'userInfoPage' })
          })

          Column() {
            ForEach(this.navList, (item: NavData, index: number) => {
              NavItemComp({
                navItem: item,
                isLine: index !== this.navList.length - 1,
                isArrowForward: true,
                clickHandel: () => {
                  if (item.title === '系统设置') {
                    this.pageInfos.pushPath({ name: 'settingPage' });
                  }
                }
              })
            })
          }
          .backgroundColor(CommonConstants.WHITE_COLOR)
          .borderRadius(CommonConstants.FILLET)

          Column({ space: CommonConstants.PADDING }) {
            Text('更多')
              .fontWeight(CommonConstants.FONT_WEIGHT_SEVEN)
            GridRow({
              columns: { sm: Constants.COLUMN_SM, md: Constants.COLUMN_MD, lg: Constants.COLUMN_LG },
              breakpoints: { value: CommonConstants.BREAK_POINTS_VALUE, reference: BreakpointsReference.WindowSize },
              gutter: CommonConstants.PADDING
            }) {
              ForEach(this.discoverList, (item: NavData) => {
                GridCol({
                  span: Constants.SPAN_ONE
                }) {
                  Column({ space: CommonConstants.PADDING / 2 }) {
                    Image(item.image)
                      .width(CommonConstants.ICON_SIZE_24).height(CommonConstants.ICON_SIZE_24)
                    Text(item.title)
                      .fontSize(CommonConstants.FONT_SIZE_12)
                  }
                }
              })
            }
          }
          .padding(CommonConstants.PADDING)
          .alignItems(HorizontalAlign.Start)
          .backgroundColor(CommonConstants.WHITE_COLOR)
          .borderRadius(CommonConstants.FILLET)

          Image($r('app.media.banner05'))
            .width(CommonConstants.FULL_WIDTH)
            .height(this.breakPoint === CommonConstants.BREAK_POINT_LG ? CommonConstants.BANNER_HEIGHT_LG :
            CommonConstants.BANNER_HEIGHT_NORMAL)
            .borderRadius(CommonConstants.FILLET)
        }
        .width(CommonConstants.FULL_WIDTH)
        .alignItems(HorizontalAlign.Start)
      }
    }
    .scrollBar(BarState.Off)
    .width(CommonConstants.FULL_WIDTH)
    .height(CommonConstants.FULL_HEIGHT)
    .padding({
      top: this.statusBarHeight + CommonConstants.PADDING,
      left: CommonConstants.PADDING,
      right: CommonConstants.PADDING,
      bottom: CommonConstants.PADDING
    })
  }
}


