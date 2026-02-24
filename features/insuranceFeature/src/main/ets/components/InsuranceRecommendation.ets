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
  recommendInsuranceItem,
  recommendInsuranceList,
} from '../viewmodel/HomeData'
@Component
export struct InsuranceRecommendation{

  @Styles
  cardStyle(){
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius('8vp')
    .margin({ bottom: '12vp' })
  }

  build() {
    Column() {
      Row() {
        Flex({justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center}) {
          Text($r('app.string.insurance_recommend_title'))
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
      .margin({bottom: '12vp'})

      Column() {
        List() {
          ForEach(recommendInsuranceList, (item: recommendInsuranceItem, index: number) => {
            ListItem() {
              Column() {
                Flex({justifyContent: FlexAlign.Start, alignItems: ItemAlign.Start}) {
                  Image(item.img)
                    .objectFit(ImageFit.Cover)
                    .width('200vp')
                  Flex({direction: FlexDirection.Column, justifyContent: FlexAlign.Start}) {
                    Text(item.title)
                      .fontSize('14fp')
                      .fontWeight(400)
                    Text(item.description)
                      .fontSize('12fp')
                      .fontColor('#aaa')
                      .margin({top: '8fp', bottom: '8fp'})
                    Row() {
                      Flex({justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center}) {
                        Text(item.price)
                          .fontSize('16fp')
                          .fontColor('#bd603e')
                        Row() {
                          Text($r('app.string.ask_everyone'))
                            .height('16fp')
                            .fontSize('8vp')
                            .fontColor('#e9bf85')
                            .padding({left: '4fp', right: '4fp'})
                            .borderRadius({topLeft : '8fp', bottomLeft: '8fp'})
                            .backgroundColor('#fff3d9')
                          Image($r('app.media.ic_right_arrow'))
                            .objectFit(ImageFit.Contain)
                            .height('12vp')
                            .width('12vp')
                        }
                      }
                    }
                  }
                  .flexGrow(1)
                  .margin({left: '12fp'})
                }
                Row() {
                  Text() {
                    Span($r('app.string.reason_for_recommendation'))
                      .fontWeight(FontWeight.Bold)
                    Span(item.recommendReason)
                  }
                  .fontSize('12fp')
                  .fontColor('#766355')
                  .margin({top: '12fp', bottom: '12fp'})
                }
                .width(StyleConstants.FULL_WIDTH)
              }
            }
          }, (item: recommendInsuranceItem) => JSON.stringify(item))
        }
      }
      .padding({top: '12vp', right: '12vp', left: '12vp'})
      .cardStyle()
    }
  }
}