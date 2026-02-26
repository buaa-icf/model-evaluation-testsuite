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

import { StyleConstants, RouterMange } from '../../commons';
import insuranceModel from '../model/InsuranceModel';
import { InsuranceTabs } from './InsuranceTabs';
import { SolutionSwiper } from './SolutionSwiper';
import ItemData from '../model/ItemData';

@Component
export struct Insurance {
  @Consume('topRectHeight') topRectHeight: number
  private swiperController: SwiperController = new SwiperController();

  build() {
    Column() {
      SearchBuilder(this.topRectHeight)

      List() {
        SwiperBuilder(insuranceModel.getSwiperImages(), this.swiperController, RouterMange.entryHapRouter)
        InsuranceTabs()
        SolutionSwiper()
        TextBuilder('保险说')
        ThirdGridBuilder(insuranceModel.getThirdGridData())
      }
      .layoutWeight(1)
      .backgroundColor('#fafafa')
    }
  }
}


@Builder
function SearchBuilder(top: number) {
  Flex({ direction: FlexDirection.Row, alignItems: ItemAlign.Center }) {
    Text('保险商城')
      .fontColor(Color.Red)
      .fontWeight(FontWeight.Bold)
      .width('20%')

    Search()
      .padding({ left: 2 })
      .searchIcon({ src: $r('app.media.ic_search') })
      .width('65%')
      .focusOnTouch(false)
      .onClick(() => {
        RouterMange.pushPathByName('HomeSearch', null)
      })

    Image($r('app.media.call'))
      .padding({ left: 9 })
      .width('8%')
  }
  .width('100%')
  .backgroundColor(Color.White)
  .borderRadius($r('sys.float.popup_border_radius'))
  .margin({ bottom: 12 })
  .padding({ top: top, left: 20 })
}

@Builder
function SwiperBuilder(images: Resource[], swiperController: SwiperController, pageStack: NavPathStack) {
  Swiper(swiperController) {
    ForEach(images,
      (img: Resource) => {
        Image(img)
          .borderRadius('16vp')
          .width(StyleConstants.FULL_PARENT)
          .height(200)
      }, (img: Resource) => JSON.stringify(img.id))
  }
  .margin({ top: '24vp' })
  .autoPlay(false)
  .loop(false)
  .prevMargin(0)
  .nextMargin(0)
  .itemSpace(0)
  .indicator( // 设置圆点导航点样式
    new DotIndicator()
      .itemWidth(0)
      .itemHeight(0)
      .selectedItemWidth(0)
      .selectedItemHeight(0)
      .color(Color.Gray)
      .selectedColor(Color.Blue)
      .right(0))
  .width('95%')
  .margin({ left: 8, right: 12, bottom: 12 })
}

@Builder
function TextBuilder(title: string) {
  Text(title)
    .fontSize('16fp')
    .fontWeight(FontWeight.Medium)
    .width(StyleConstants.FULL_PARENT)
    .margin({ top: '8vp', left: '8vp' })
    .fontColor(Color.Black)
    .margin({ left: 12, right: 12, bottom: 12 })
}

@Builder
function ThirdGridBuilder(items: ItemData[]) {
  // 网格
  Grid() {
    ForEach(items, (thirdItem: ItemData) => {
      GridItem() {
        Column() {
          Image(thirdItem.img)
            .height('86%')
            .borderRadius($r('sys.float.popup_border_radius'))
          Text(thirdItem.title)
            .fontSize(12)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .maxLines(1)
          Row() {
            Text(thirdItem.date)
              .fontSize(8)
          }
        }
        .alignItems(HorizontalAlign.Start)
      }
      .padding({ top: '0vp' })
      .borderRadius('3vp')
      .align(Alignment.TopStart)
      .width("90%")
      .height(StyleConstants.FULL_PARENT)
    }, (secondItem: ItemData) => JSON.stringify(secondItem))
  }
  .width('100%')
  .height('60%')
  .columnsTemplate('1fr 1fr')
  .rowsTemplate('1fr 1fr')
  .margin({ bottom: '0vp' })
  .backgroundColor(Color.White)
  .borderRadius($r('sys.float.popup_border_radius'))
}
