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

import { StyleConstants } from '../commons/basic/constants/StyleConstants'
import {
  TabItemModel,
  headlinesTabs,
  headlinesDataItem,
  headlinesDataList
} from '../viewmodel/HomeData'
@Component
export struct Headlines {
  @State fontColor: string = '#182431'
  @State selectedFontColor: string = '#ff4b38'
  @State headLinesIndex: number = 0
  private headLinesController: TabsController = new TabsController()

  @Styles
  cardStyle(){
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius('8vp')
    .margin({ bottom: '12vp' })
  }

  @Builder
  headlinesTabBuilder(index: number, name: Resource | string ) {
    Column() {
      Text(name)
        .fontColor(this.headLinesIndex === index ? this.selectedFontColor : this.fontColor)
        .fontSize(16)
        .fontWeight(this.headLinesIndex === index ? 500 : 400)
        .margin({ top: 12, bottom: 4 })
      Divider()
        .width('20vp')
        .strokeWidth(2)
        .color(this.selectedFontColor)
        .opacity(this.headLinesIndex === index ? 1 : 0)
    }
    .padding({left: '8vp', right: '8vp'})
  }

  @Builder
  headlinesContent() {
    List({ space: 20, initialIndex: 0 }) {
      ForEach(headlinesDataList, (item: headlinesDataItem, index: number) => {
        ListItem() {
          Flex() {
            Column() {
              Text(item.title)
                .width(StyleConstants.FULL_WIDTH)
                .fontSize('14fp')
                .margin({bottom: '24vp'})
              Text(item.time)
                .width(StyleConstants.FULL_WIDTH)
                .fontSize('12fp')
                .fontColor('#aaa')
            }
            Image(item.img)
              .objectFit(ImageFit.Cover)
              .width('200vp')
          }
        }
      }, (item: headlinesDataItem) => JSON.stringify(item))
    }
    .scrollBar(BarState.Off)
    .divider({ strokeWidth: 1, color: '#aaa', startMargin: 0, endMargin: 0 })
  }

  build() {
    Column() {
      Row() {
        Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
          Text($r('app.string.headlines_title'))
            .fontSize('16fp')
            .fontColor(Color.Black)
          Row() {
            Text($r('app.string.action_more'))
              .fontSize('12fp')
              .fontColor(Color.Black)
            Image($r('app.media.ic_right_arrow'))
              .objectFit(ImageFit.Contain)
              .height('12vp')
              .width('12vp')
          }
        }
      }
      .margin({ bottom: '12vp' })

      Column() {
        Tabs({ barPosition: BarPosition.Start, index: this.headLinesIndex, controller: this.headLinesController }) {
          ForEach(headlinesTabs, (item: TabItemModel, index: number) => {
            TabContent() {
              Column() {
                this.headlinesContent();
              }
              .justifyContent(FlexAlign.Start)
              .alignItems(HorizontalAlign.Start)
            }
            .tabBar(this.headlinesTabBuilder(index, item.title))
          }, (item: TabItemModel) => JSON.stringify(item))
        }
        .height(headlinesDataList.length * 96)
        .vertical(false)
        .barWidth(320)
        .barHeight(56)
        .scrollable(true)
        .barMode(BarMode.Scrollable)
        .animationDuration(400)
        .onChange((index: number) => {
          this.headLinesIndex = index;
        })
        .padding({bottom: '8vp'})
        .backgroundColor(Color.White)
      }
      .padding({right: '12vp', left: '12vp'})
      .cardStyle()
    }
  }
}