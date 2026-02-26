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

import PreferredDes from '../model/PreferredDes'
import PreferredItem from '../model/PreferredItem'
import insuranceModel from '../model/InsuranceModel'
import { hilog } from '@kit.PerformanceAnalysisKit'

@Component
export struct InsuranceTabs {
  @State tabsHeight: number = 182
  private controller: TabsController = new TabsController()

  build() {
    Column() {
      Row() {
        Text('优选保险')
          .width('80%')
        Text('更多')
          .onClick(() => {

          })
      }.width('100%')

      Tabs({ controller: this.controller }) {
        TabContent() {
          PreferredBuilder(insuranceModel.hotSellData)
        }
        .tabBar($r('app.string.hot_selling'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.hotSellTabHeight
        })

        TabContent() {
          PreferredBuilder(insuranceModel.newProductData)
        }
        .tabBar($r('app.string.new_products'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.newProductHeight
        })

        TabContent() {
          PreferredBuilder(insuranceModel.propertyData)
        }
        .tabBar($r('app.string.property'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.propertyHeight
        })

        TabContent() {
          PreferredBuilder(insuranceModel.healthcareData)
        }
        .tabBar($r('app.string.healthcare'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.healthcareHeight
        })

        TabContent() {
          PreferredBuilder(insuranceModel.pensionsData)
        }
        .tabBar($r('app.string.pensions'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.pensionsHeight
        })

        TabContent() {
          PreferredBuilder(insuranceModel.travelData)
        }
        .tabBar($r('app.string.travel'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.travelHeight
        })

        TabContent() {
          PreferredBuilder(insuranceModel.seriousIllnessData)
        }
        .tabBar($r('app.string.serious_illness'))
        .align(Alignment.Top)
        .onWillShow(() => {
          this.tabsHeight = insuranceModel.seriousIllnessHeight
        })
      }
      .vertical(false)
      .scrollable(true)
      .barMode(BarMode.Scrollable)
      .barHeight(32)
      .animationDuration(400)
      .onChange((index: number) => {
        hilog.info(0x0000,'',index.toString())
      })
      .height(this.tabsHeight)
      .width('100%')
    }
    .width('95%')
    .backgroundColor(Color.White)
    .borderRadius($r('sys.float.popup_border_radius'))
    .margin({ left: 8, right: 12 })
  }
}

@Builder
function PreferredBuilder(preferredItem: PreferredItem[]) {

  Column() {
    ForEach(preferredItem, (item: PreferredItem) => {
      Column() {
        PreferredItemColum(item)

        if (item.advantage) {
          Stack({ alignContent: Alignment.Center }) {
            Image($r('app.media.solution'))
              .objectFit(ImageFit.Cover)
            Text('推荐理由：享高端医疗资源，无限次高额垫付')
              .width('94%')
              .height('60%')
              .fontSize(12)
          }
          .width('100%')
          .height(30)
          .padding({ top: '2vp' })
        }
      }.padding({ top: '10vp' })
    })
  }

}

@Builder
function PreferredItemColum(item: PreferredItem) {
  Row() {
    Image(item.img)
      .width(94)
      .borderRadius($r('sys.float.popup_border_radius'))
    Column() {
      Text(item.title)
        .width('100%')
        .fontWeight(FontWeight.Bold)
        .fontSize(16)
        .padding({ left: 10 })
      Flex({ wrap: FlexWrap.NoWrap }) {

        ForEach(item.des, (des: PreferredDes) => {
          Flex({ direction: FlexDirection.Column }) {
            Text(des.des1)
              .fontColor(Color.Red)
              .fontSize(17)
              .padding({ left: 10 })
            Text(des.des2)
              .fontSize(15)
              .padding({ left: 10 })
          }
          .height(60)

          Blank().width(10)
        })
      }

      Text(item.price)
        .width('100%')
        .fontSize(16)
        .padding({ left: 10 })
    }
    .width('70%')
  }
}
