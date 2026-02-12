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
import { UserData } from '../model/UserModel';

@Component
export struct UserInfoPage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  firstList: NavData[] = [{ title: '头像' }, { title: '昵称' }, { title: '等级' }, { title: '生日' }, { title: '年龄' }, { title: '身高' },
    { title: '婚姻状况' }, { title: '城市' }, { title: 'IP属地' }];

  build() {
    NavDestination() {
      Scroll() {
        Column() {
          PageHeaderComp({
            title: '个人信息',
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
                  isArrowForward: true,
                  customBuilderParam: () => {
                    this.userHeadPortraitBuilder(item.title)
                  }
                })
              })
            }.columnStyle()

            NavItemComp({
              navItem: { title: '收货地址' },
              isLine: false,
              isArrowForward: true
            })
          }
          .padding(CommonConstants.PADDING)
        }
      }
      .padding({ top: this.statusBarHeight })
    }
    .hideTitleBar(true)
    .backgroundColor(CommonConstants.MAIN_BACKGROUND_COLOR)
  }

  @Builder
  userHeadPortraitBuilder(title: string) {
    if (title === '头像') {
      Image(UserData.userHeadPortrait)
        .width(CommonConstants.ICON_SIZE_24)
    }
    if (title === '昵称') {
      Text(UserData.userName)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === '等级') {
      Text(`LV${UserData.level}`)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === '生日') {
      Text(UserData.birthday)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === '年龄') {
      Text(`${UserData.age}岁`)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === '身高') {
      Text(`${UserData.userHeight}厘米`)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === '婚姻状况') {
      Text(UserData.maritalStatus)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === '城市') {
      Text(UserData.city)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
    if (title === 'IP属地') {
      Text(UserData.IP)
        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
    }
  }
}

@Extend(Column)
function columnStyle() {
  .backgroundColor(CommonConstants.WHITE_COLOR)
  .borderRadius(CommonConstants.FILLET)
}

