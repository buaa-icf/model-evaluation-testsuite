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

import { StyleConstants } from '../../commons/basic/constants/StyleConstants';
import { RouterMange } from '../../commons/router/utils/RouterMange';
import { topSearchesItem, topSearchesData } from '../model/SearchPageData'
import { JSON } from '@kit.ArkTS'
@Preview
@Component
export struct SearchPage {
  @Consume('topRectHeight') topRectHeight: string
  // TextInput输入的值
  @State inputValue: string = '';
  private controller: TextInputController = new TextInputController()

  @Builder
  SearchTitle() {
    Row() {
      Image($r('app.media.left_icon'))
        .width(40)
        .onClick(() => {
          RouterMange.pop();
        })
        .margin({left:8,right:8})
      Flex({ justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center }) {
        Row(){
          Image($r('sys.media.ohos_ic_public_search_filled'))
            .width(15)
            .margin({ left: 13 })
          Stack(){
            TextInput({ placeholder: $r('app.string.motor_insurance'), text:this.inputValue, controller: this.controller })
              .fontSize(16)
              .fontColor(Color.Black)
              .backgroundColor($r('app.color.page_background'))
            Divider()
              .height(18)
              .strokeWidth(1)
              .color('#ffbcbcbc')
              .vertical(true)
              .margin({ left: 155})
            Text('搜索')
              .fontSize(14)
              .fontColor('#0A59F7')
              .margin({ left: 210})
          }
        }
        .backgroundColor($r('app.color.page_background'))
        .borderRadius(20)
        .width('75%')
        .margin({ right: 30})
      }
    }
    .width('100%')
    .padding({ top: '12vp', bottom: '12vp' })
    .margin({ top: this.topRectHeight})
  }

  @Builder
  TopSearches() {
    Column() {
      Row() {
        Text($r('app.string.top_searches'))
          .width(StyleConstants.FULL_WIDTH)
          .margin({ top: 24, bottom:16})
          .fontSize(18)
          .fontColor(Color.Black)
          .fontWeight('bold')

      }
      Row() {
        Flex({justifyContent: FlexAlign.Start, wrap: FlexWrap.Wrap}) {
          ForEach(topSearchesData, (item: topSearchesItem, index: number) => {
            Text(item.title)
              .fontSize('14fp')
              .width(98)
              .height(28)
              .padding('8fp')
              .margin({right: '12fp', bottom: '12fp'})
              .backgroundColor($r('app.color.page_background'))
              .borderRadius('12fp')
              .padding({left: 20})
          }, (item: topSearchesItem) => JSON.stringify(item))
        }
      }
    }
  }


  build() {
    NavDestination(){
      Stack({ alignContent: Alignment.Top }) {
        Flex({ direction: FlexDirection.Column }) {
          this.SearchTitle()
          Scroll() {
            Column() {
              this.TopSearches();
            }
          }
          .scrollBar(BarState.Off)
        }
        .padding({ left: '12vp', right: '12vp' })
      }
    }
    .hideTitleBar(true)
  }
}
