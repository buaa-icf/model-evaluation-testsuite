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
  recommendsButtons,
  ButtonInfoModel,
} from '../viewmodel/HomeData'

@Component
export struct RecommendsInfo{

  build() {
    Column() {
      Flex({justifyContent: FlexAlign.SpaceAround}) {
        ForEach(recommendsButtons, (item: ButtonInfoModel, index?: number) => {
          Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center  }) {
            Image(item.img)
              .width('40vp')
              .height('40vp')
            Text(item.title)
              .fontSize(14)
              .fontColor(Color.White)
              .margin({top: '8vp'})
          }
        }, (item: ButtonInfoModel) => JSON.stringify(item))
      }
      Flex({direction: FlexDirection.Column, justifyContent: FlexAlign.Start}) {
        Text($r('app.string.recommends_title'))
          .fontSize('18fp')
          .fontColor(Color.White)
          .fontWeight('semibold')
          .margin({bottom: '4vp',top:24})
        Text($r('app.string.recommends_desc'))
          .fontSize('14fp')
          .fontColor(Color.White)
          .margin({bottom: '8vp',top:4})
          .fontWeight('regular')

        Text() {
          Span($r('app.string.check_it_out'))
            .fontSize('14fp')
            .fontColor(Color.Red)
        }
        .margin({bottom: 20,top:5})
        .padding({left: '16vp', right: '16vp', top: '4vp', bottom: '4vp'})
        .backgroundColor(Color.White)
        .borderRadius('15vp')
        .width(100)
        .height(28)
      }
      .width('100%')
      .margin({left: '24vp', top:'4vp'})
    }
    .margin({top: '8vp', bottom: '16vp'})
  }
}