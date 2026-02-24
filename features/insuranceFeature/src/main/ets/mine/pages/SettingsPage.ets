/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

import { PageHeaderComp } from '../../commons/basic/components/PageHeaderComp';
import { CommonConstants } from '../../commons/basic/constants/CommonConstants';

interface item {
  title: string
  type: string
}

@Component
export struct SettingsPage {
  listData: item[] = [
    { title: '账号与安全', type: 'accountSecurity' },
    { title: '消息中心', type: 'notification' },
    { title: '清除缓存', type: 'clearStorage' },
    { title: '关于我们', type: 'aboutUs' },
    { title: '我的下载', type: 'download' },
    { title: '大字模式', type: 'largeCharacter' },
    { title: '隐私管理', type: 'privacy' },
    { title: '公开信息披露', type: 'publicInformation' }
  ]
  @StorageProp('avoidArea') topHeight: number = 0;

  @Builder
  settingListItem(itemData: item) {
    Column() {
      Row() {
        Text(`${itemData.title}`)
          .fontSize(13)
          .fontWeight(450)
        Blank()
        if (itemData.type === 'largeCharacter') {
          Toggle({ type: ToggleType.Switch, isOn: false })
            .width(30)
            .height(20)
        } else {
          if (itemData.type === 'clearStorage') {
            Text('106.7M').fontSize(12).fontColor('#ffa7a4a4').margin({ right: 5 })
          }
          Image($r('app.media.mi_ic_right_arrow'))
            .width(12)
            .height(12)
        }
      }
      .padding(CommonConstants.MAIN_PADDING)
      .width(CommonConstants.COLUMN_WIDTH)
      .backgroundColor('#fff')

      Divider()
    }
    .width(CommonConstants.COLUMN_WIDTH)
    .padding({ left: CommonConstants.MAIN_PADDING, right: CommonConstants.MAIN_PADDING })
  }

  build() {
    NavDestination() {
      Column() {
        PageHeaderComp({
          title: '设置',
        })
        List() {
          ForEach(this.listData, (itemData: item) => {
            ListItem() {
              this.settingListItem(itemData)
            }
          })
        }

        Row() {
          Text('退出登录')
            .fontSize(20)
            .fontWeight(450)
            .fontColor(Color.White)
        }
        .margin({ top: '92%' })
        .width('90%')
        .height('6%')
        .backgroundColor('#ff1111')
        .justifyContent(FlexAlign.Center)
        .borderRadius(25)
      }
      .width(CommonConstants.COLUMN_WIDTH)
      .height(CommonConstants.COLUMN_HEIGHT)
      .backgroundColor('#ffefeeee')
      .padding({ top: this.topHeight })

    }
    .hideTitleBar(true)
  }
}
