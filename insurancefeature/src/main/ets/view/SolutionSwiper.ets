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

import { StyleConstants } from '../constants/StyleConstants'
import { RouterMange } from '../utils/RouterMange'
import { TabBarDataType } from '../model/DataType';
import insuranceModel from '../model/InsuranceModel'
import PreferredDes from '../model/PreferredDes';
import SolutionItem from '../model/SolutionItem';
import { TABINFO } from '../model/TabBarData';
import { LengthMetrics } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';

@Component
export struct SolutionSwiper {
  @Provide curIndex: number = 0
  private swiperController: SwiperController = new SwiperController();

  build() {
    Stack({ alignContent: Alignment.Bottom }) {
      Image($r('app.media.fangan'))
        .objectFit(ImageFit.Fill)

      PreferredBuilder({ curIndex: $curIndex })
        .height('85%')
      Swiper(this.swiperController) {
        ForEach(insuranceModel.getSolutionItem(), (item: SolutionItem, index?: number) => {
          Stack({ alignContent: Alignment.Top }) {
            Image(item.img1)
              .borderRadius('12vp')
              .width(StyleConstants.FULL_PARENT)
            Image(item.img2)
              .borderRadius('12vp')
              .width(StyleConstants.FULL_PARENT)
              .height('50%')
            Column() {
              Row() {
                Column() {
                  Text(item.title)
                    .width('100%')
                    .height('20%')
                    .borderRadius('8vp')
                    .margin({ left: 12, top: 10 })
                  Text(item.des)
                    .width('100%')
                    .height('20%')
                    .borderRadius('8vp')
                    .margin({ left: 12 })

                }
                .width('70%')

                Row() {
                  Image(item.img3)
                    .borderRadius('12vp')
                    .height('50%')
                }
              }

              Flex({ wrap: FlexWrap.NoWrap }) {
                ForEach(item.advantage, (preferred: PreferredDes, index?: number) => {
                  Flex({ direction: FlexDirection.Column }) {
                    Text(preferred.des1)
                      .fontSize(14)
                      .fontColor(Color.White)
                    Text(preferred.des2)
                      .fontSize(14)
                      .fontColor(Color.White)
                  }

                  Blank().width(10)
                })
              }
              .height('30%')
              .margin({ left: 12, top: 10 })
            }

          }
        })
      }
      .margin({ top: '24vp' })
      .autoPlay(false)
      .loop(false)
      .prevMargin(8)
      .nextMargin(8)
      .itemSpace(8)
      .indicator(false)
      .index(this.curIndex)
      .onClick(() => {
      })
      .onChange((index: number) => {
        this.curIndex = index
        hilog.info(0x0000,'',index.toString())
      })
      .height('70%')
      .borderRadius('8vp')
    }
    .height('31%')
    .width('100%')
    .borderRadius('8vp')
    .margin({ bottom: 12 })
  }
}

@Component
struct PreferredBuilder {
  @Link curIndex: number;

  build() {

    Flex({
      direction: FlexDirection.Row,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Center,
      space: { main: LengthMetrics.px(50), cross: LengthMetrics.px(50) }
    }) {
      ForEach(TABINFO, (item: TabBarDataType, tabIndex: number) => {
        // 单独一个TabBar组件
        TabItem({
          tabBarIndex: tabIndex,
          curIndex: $curIndex,
        })
      })
    }
    .padding({ left: 10 })
  }
}

@Component
struct TabItem {
  @Prop tabBarIndex: number; // tabBar下标
  @Link curIndex: number; // 初始化被选定的tabBar下标

  build() {
    Column() {
      Button() {
        Text(TABINFO[this.tabBarIndex].title)
          .fontSize(9)
          .fontColor(this.curIndex === this.tabBarIndex ? Color.Red : Color.Gray)
      }
      .height('8%')
      .width('100%')
      .backgroundColor(Color.White)
      .borderColor(this.curIndex === this.tabBarIndex ? Color.Red : Color.White)
      .borderWidth(0.1)
    }
    .width(60)
    .onClick(() => {
      this.curIndex = this.tabBarIndex;
    })
  }
}
