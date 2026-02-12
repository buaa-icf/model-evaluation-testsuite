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

import { PageHeaderComp, NavData, NavItemComp, CommonConstants } from '../../common/Index';

@Component
export struct SettingPage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  firstList: NavData[] =
    [{ title: '账号与安全' }, { title: '消息通知' }, { title: '青少年模式' }, { title: '帮助与反馈' }];
  secondList: NavData[] = [{ title: '智能设备' }, { title: '个人信息与权限' }, { title: '通用' }];
  thirdList: NavData[] = [{ title: '关于APP' }, { title: '分享APP' }];

  build() {
    NavDestination() {
      Scroll() {
        Column() {
          PageHeaderComp({
            title: '系统设置',
            backAction: () => {
              this.pageInfos.pop()
            }
          })
          Column({ space: CommonConstants.PADDING }) {
            Column() {
              ForEach(this.firstList, (item: NavData, index: number) => {
                NavItemComp({
                  navItem: item,
                  isLine: index !== this.firstList.length - 1,
                  isArrowForward: true
                })
              })
            }.columnStyle()

            Column() {
              ForEach(this.secondList, (item: NavData, index: number) => {
                NavItemComp({
                  navItem: item,
                  isLine: index !== this.secondList.length - 1,
                  isArrowForward: true
                })
              })
            }.columnStyle()

            Column() {
              ForEach(this.thirdList, (item: NavData, index: number) => {
                NavItemComp({
                  navItem: item,
                  isLine: index !== this.thirdList.length - 1,
                  isArrowForward: true
                })
              })
            }.columnStyle()

            Column({ space: CommonConstants.PADDING / 2 }) {
              Text('退出APP')
                .fontColor(Color.Red)
                .backgroundColor(CommonConstants.WHITE_COLOR)
                .padding(CommonConstants.PADDING)
                .width(CommonConstants.FULL_WIDTH)
                .borderRadius(CommonConstants.FILLET)
                .textAlign(TextAlign.Center)
              Text('《个人信息收集》《三方信息共享清单》《隐私政策》')
                .fontSize(CommonConstants.FONT_SIZE_12)
                .fontColor(CommonConstants.MAIN_COLOR)
            }
          }
          .padding(CommonConstants.PADDING)
        }
      }
      .padding({ top: this.statusBarHeight })
    }
    .hideTitleBar(true)
    .backgroundColor(CommonConstants.MAIN_BACKGROUND_COLOR)
  }
}

@Extend(Column)
function columnStyle() {
  .backgroundColor(CommonConstants.WHITE_COLOR)
  .borderRadius(CommonConstants.FILLET)
}

