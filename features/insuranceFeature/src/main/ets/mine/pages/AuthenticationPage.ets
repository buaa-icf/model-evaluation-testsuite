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
import { RouterMange } from '../../commons/router/utils/RouterMange';
import { HeaderConstants } from '../constants/HeaderConstants';
import { hilog } from '@kit.PerformanceAnalysisKit';

interface item {
  title: string
  type: string
}

class Info {
  id: string = 'a';
  name: string = 'b';
}

@Component
export struct AuthenticationPage {
  @State idNum1: string = '';
  @State name1: string = '';
  listData: item[] = [
    { title: '证件类型', type: 'cardType' },
    { title: '证件号码', type: 'cardId' },
    { title: '实名姓名', type: 'cardName' }
  ]
  @StorageProp('avoidArea') topHeight: number = 0;

  @Builder
  settingListItem(itemData: item) {
    Column() {


      Row() {
        Text(itemData.title)
          .fontSize(13)
          .fontWeight(450)
        Blank()
        if (itemData.type === 'cardType') {
          Text('身份证')
            .fontSize(13)
            .fontWeight(450)
        } else if (itemData.type === 'cardId') {
          Text(this.idNum1)
            .fontSize(13)
            .fontWeight(450)
        } else if (itemData.type === 'cardName') {
          Text(this.name1)
            .fontSize(13)
            .fontWeight(450)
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
          title: '身份认证',
        })
        Row() {
          Image($r('app.media.mi_people'))
            .width(HeaderConstants.PIC_HEIGHT)
            .height(HeaderConstants.PIC_WIDTH)
            .margin({ right: CommonConstants.MAIN_PADDING })
        }
        .justifyContent(FlexAlign.Center)

        Row() {
          Text('身份证识别')
            .fontColor('#FF835605')
            .fontSize(CommonConstants.BREAK_POINT_LG)
            .fontWeight(FontWeight.Bold)
            .onClick(() => {
              let tmp = new Info()
              RouterMange.entryHapRouter.pushPathByName('CredentialsPage', tmp, (popInfo) => {
                this.idNum1 = (popInfo.result as Info).id
                this.name1 = (popInfo.result as Info).name
                hilog.info(0x0000, '', 'test ABC' + this.idNum1)
                hilog.info(0x0000, '', 'test ABCD' + this.name1)
              })
            })
        }
        .margin(10)

        Row() {
          Text('温馨提示：身份信息将用于自动关联在我司购买的保单、办理保安理赔、使用保单相关服务等场景，为您提供更为便捷完善的服务，同事我司将采用完善的安全措施确保您的信息安全。')
            .fontSize(13)
            .fontWeight(400)
            .fontColor('#FFA07A')
        }
        .margin(15)

        List() {
          ForEach(this.listData, (itemData: item) => {
            ListItem() {
              this.settingListItem(itemData)
            }
          })
        }
      }

      .width(CommonConstants.COLUMN_WIDTH)
      .height(CommonConstants.COLUMN_HEIGHT)
      .backgroundColor('#ffefeeee')
    }
    .hideTitleBar(true)
  }
}