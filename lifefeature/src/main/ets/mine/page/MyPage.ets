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

import CommonConstants from '../../common/constants/CommonConstants'
import ItemData from '../modle/ItemData'
import MainViewModel from '../modle/MainViewModel'
import { TopPage } from './TopPage'


@Builder
function secondGridBuilder(items: ItemData[], homePageStack: NavPathStack) {
  Grid() {
    ForEach(items, (item: ItemData) => {
      GridItem() {
        Column() {
          Image(item.img)
            .width('32vp')
            .height('32vp')
          Text(item.title)
            .fontSize('14fp')
            .margin({ top: '21vp' })
        }
      }
      .onClick(() => {
      })
    }, (item: ItemData) => JSON.stringify(item))
  }
  .columnsTemplate('1fr 1fr 1fr')
  .columnsGap('8vp')
  .rowsGap('12vp')
  .padding({ top: '32vp' })
  .height('98vp')
  .backgroundColor(Color.White)
}

@Builder
function thirdGridBuilder(items: ItemData[], homePageStack?: NavPathStack) {
  Grid() {
    ForEach(MainViewModel.getThirdGridData(), (thirdItem: ItemData) => {
      GridItem() {
        Column() {
          Text(thirdItem.title)
            .fontSize('16fp')
            .fontWeight(FontWeight.Regular)
            .margin({ top: '10vp' })
        }
        .alignItems(HorizontalAlign.Start)
      }
      .borderRadius(8)
      .padding({ top: '8vp', left: '8vp' })
      .align(Alignment.TopStart)
      .backgroundImage(thirdItem.img)
      .backgroundImageSize(ImageSize.Cover)
      .backgroundColor('#050A59F7')
      .width('175vp')
      .height('90vp')
    }, (secondItem: ItemData) => JSON.stringify(secondItem))
  }
  .height('200vp')
  .rowsGap('16vp').columnsGap('16vp').alignSelf(ItemAlign.Center)
}

@Builder
function fourthGridBuilder(items: ItemData[], homePageStack: NavPathStack) {
  Grid() {
    ForEach(items, (item: ItemData) => {
      GridItem() {
        Column() {
          Image(item.img)
            .width('32vp')
            .height('32vp')
          Text(item.title)
            .fontSize('12fp')
            .margin({ top: '8vp' })
        }
      }
      .onClick(() => {
      })
    }, (item: ItemData) => JSON.stringify(item))
  }
  .columnsTemplate('1fr 1fr 1fr')
  .columnsGap('8vp')
  .rowsGap('12vp')
  .padding({ top: '12vp' })
  .height('124vp')
  .backgroundColor(Color.White)
}

@Builder
function textBuilder(title: ResourceStr) {
  Text(title)
    .fontSize('18fp')
    .fontWeight(FontWeight.Medium)
    .width(CommonConstants.FULL_PARENT)
    .margin({ top: '38vp', left: '12vp' })
    .fontColor(Color.Black)
    .fontWeight(FontWeight.Bold)
}

@Builder
function textMyBuilder(title: ResourceStr) {
  Text(title)
    .fontSize('18fp')
    .fontWeight(FontWeight.Medium)
    .width(CommonConstants.FULL_PARENT)
    .margin({ top: '18vp', left: '12vp' })
    .fontColor(Color.Black)
    .fontWeight(FontWeight.Bold)
}

@Component
export struct MyPage {
  private homePageStack: NavPathStack = new NavPathStack();

  build() {
    Navigation(this.homePageStack) {
      List() {
        ListItem() {
          Flex({ direction: FlexDirection.Column }) {
            TopPage()
            textBuilder($r('app.string.common_services'))
            secondGridBuilder(MainViewModel.getSecondGridData(), this.homePageStack)
            textBuilder($r('app.string.my_data'))
            thirdGridBuilder(MainViewModel.getThirdGridData())
            textMyBuilder($r('app.string.my_id_card'))
            fourthGridBuilder(MainViewModel.getFourthGridData(), this.homePageStack)
          }
        }
      }
      .height(CommonConstants.FULL_PARENT)
      .scrollBar(BarState.Off)
    }
    .backgroundColor(Color.White)
    .hideTitleBar(true)
  }
}
