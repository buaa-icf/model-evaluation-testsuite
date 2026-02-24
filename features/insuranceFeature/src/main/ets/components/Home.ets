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

import { RouterMange } from '../commons/router/utils/RouterMange'
import { searchSwiper } from '../viewmodel/HomeData'
import { RecommendsInfo } from './RecommendsInfo'
import { AllBusiness } from './AllBusiness'
import { Notification } from './Notification'
import { ReferralLink } from './ReferralLink'
import { InsuranceRecommendation } from './InsuranceRecommendation'
import { Headlines } from './Headlines'

@Component
export struct Home {
  @Consume('locality') locality: string;
  @Consume('topRectHeight') topRectHeight: string;

  @Builder
  SearchTitle() {
    Row() {
      Flex({ justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center }) {
        Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceBetween,alignItems: ItemAlign.Center }){
          Text($r('app.string.search_title_insurance_name'))
            .fontSize('20fp')
            .fontColor(Color.White)
            .fontWeight('bold')
        }
        Row() {
          Image($r('sys.media.ohos_ic_public_search_filled'))
            .width('16vp')
            .height('16vp')
            .margin({
              left: '12vp',
              right: '8vp'
            })
          Swiper() {
            ForEach(searchSwiper, (item: Resource) => {
              Column() {
                Text(item)
                  .fontSize($r('app.float.small_font_size'))
                  .fontColor('#000000')
                  .opacity(0.6)
              }
              .alignItems(HorizontalAlign.Start)
            }, (item: Resource) => JSON.stringify(item))
          }
          .autoPlay(true)
          .loop(true)
          .vertical(true)
          .indicator(false)
        }
        .height('32vp')
        .width('50%')
        .borderRadius('20vp')
        .backgroundColor(Color.White)
        .onClick(() => {
          RouterMange.pushPathByName('HomeSearch', null)
        })
        .margin({
          left: '8vp',
          right: '8vp'
        })
        Row() {
          Text(this.locality)
            .fontSize('16fp')
            .fontColor(Color.White)
          Image($r('app.media.ic_public_arrow_down_0'))
            .width('16vp')
            .height('16vp')
            .margin({
              left: '2vp',
            })
        }
      }
    }
    .width('100%')
    .height('60vp')
    .padding({ top: '12vp', bottom: '12vp' })
    .margin({top: this.topRectHeight})
  }

  build() {
    Stack({ alignContent: Alignment.Top }) {
      Column()
        .width('100%')
        .height(300)
        .linearGradient({
          direction: GradientDirection.Bottom, // 渐变方向
          repeating: true, // 渐变颜色是否重复
          colors: [['#EA2D4F', 0.0],  ['#FC563B', 1.0]] // 数组末尾元素占比小于1时满足重复着色效果
        })
      Flex({ direction: FlexDirection.Column }) {
        this.SearchTitle()
        Scroll() {
          Column() {
            RecommendsInfo();
            AllBusiness();
            Notification();
            ReferralLink();
            InsuranceRecommendation();
            Headlines();
          }
        }
        .scrollBar(BarState.Off)
      }
      .padding({ left: '12vp', right: '12vp' })
    }
  }
}
