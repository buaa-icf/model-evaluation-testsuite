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

import {
  TabItemModel,
  recommendsTabs,
} from '../viewmodel/HomeData'
@Component
export struct ReferralLink {
  @State fontColor: string = '#182431'
  @State selectedFontColor: string = '#ff4b38'
  @State currentIndex: number = 0
  private controller: TabsController = new TabsController()
  private timer: number | null = null;

  aboutToAppear(): void {
    this.tabSetInterval();
  }

  aboutToDisappear(): void {
    this.tabClearInterval();
  }

  tabSetInterval() {
    this.timer = setInterval(() => {
      this.currentIndex += 1
      if (this.currentIndex > 4) {
        this.currentIndex = 0;
      }
    }, 5000);
  }

  tabClearInterval() {
    if (this.timer) {
      clearInterval(this.timer)
    }
  }

  @Styles
  cardStyle(){
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius($r('sys.float.popup_border_radius'))
    .margin({ bottom: '12vp' })
  }

  @Builder
  tabBuilder(index: number, name: Resource | string ) {
    Column() {
      Text(name)
        .fontColor(this.currentIndex === index ? this.selectedFontColor : this.fontColor)
        .fontSize(16)
        .fontWeight(this.currentIndex === index ? 500 : 400)
        .margin({ top: 12, bottom: 4 })
      Divider()
        .width('20vp')
        .strokeWidth(2)
        .color(this.selectedFontColor)
        .opacity(this.currentIndex === index ? 1 : 0)
    }.width('80vp')
  }

  build() {
    Flex({alignItems: ItemAlign.Center,justifyContent: FlexAlign.SpaceAround}) {
      Tabs({ barPosition: BarPosition.Start, index: this.currentIndex, controller: this.controller }) {
        ForEach(recommendsTabs, (item: TabItemModel, index: number) => {
          TabContent() {
            Image(item.img)
              .width('100%')
              .height('100%')
          }
          .tabBar(this.tabBuilder(index, item.title))
        }, (item: TabItemModel) => JSON.stringify(item))
      }
      .vertical(false)
      .barWidth(320)
      .barHeight(56)
      .scrollable(true)
      .barMode(BarMode.Scrollable)
      .animationDuration(400)
      .onChange((index: number) => {
        this.currentIndex = index;
        this.tabClearInterval();
        this.tabSetInterval();
      })
      .width('94%')
      .height(280)
      .padding({bottom: '8vp'})
      .backgroundColor(Color.White)
    }
    .cardStyle()
  }
}