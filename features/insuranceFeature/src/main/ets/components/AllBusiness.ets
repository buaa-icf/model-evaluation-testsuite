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
  allButtonsPart,
  allButtonsOthers,
  ButtonInfoModel,
} from '../viewmodel/HomeData'

@Component
export struct AllBusiness{

  @Styles
  cardStyle(){
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius($r('sys.float.popup_border_radius'))
    .margin({ bottom: '12vp' })
  }

  build() {
    Row() {
      Swiper() {
        List({ space: '12vp' }) {
          ForEach(allButtonsPart, (item: ButtonInfoModel) => {
            ListItem() {
              Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center  }) {
                Image(item.img)
                  .width(24)
                  .height(24)
                Text(item.title)
                  .fontSize('12fp')
                  .fontColor(Color.Black)
                  .margin({top: '8vp' ,bottom:'8vp'})
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
              }
            }
            .margin({ left: '6vp', right: '6vp' })
            .onClick(() => {

            })
          }, (item: ButtonInfoModel) => JSON.stringify(item))
        }
        .padding({bottom: '24vp', top: '12vp'})
        .margin({ left: '6vp', right: '6vp'})
        .listDirection(Axis.Vertical)
        .lanes(5)

        List({ space: '12vp' }) {
          ForEach(allButtonsPart, (item: ButtonInfoModel) => {
            ListItem() {
              Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center  }) {
                Image(item.img)
                  .width(24)
                  .height(24)
                Text(item.title)
                  .fontSize('12fp')
                  .fontColor(Color.Black)
                  .margin({top: '8vp' ,bottom:'8vp'})
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
              }
            }
            .margin({ left: '6vp', right: '6vp' })
            .onClick(() => {

            })
          }, (item: ButtonInfoModel) => JSON.stringify(item))
        }
        .padding({bottom: '24vp', top: '12vp'})
        .margin({ left: '6vp', right: '6vp'})
        .listDirection(Axis.Vertical)
        .lanes(5)

        List({ space: '12vp' }) {
          ForEach(allButtonsOthers, (item: ButtonInfoModel) => {
            ListItem() {
              Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center  }) {
                Image(item.img)
                  .width(24)
                  .height(24)
                Text(item.title)
                  .fontSize('12fp')
                  .fontColor(Color.Black)
                  .margin({top: '8vp' ,bottom:'8vp'})
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
              }
            }
            .margin({ left: '6vp', right: '6vp' })
            .onClick(() => {

            })
          }, (item: ButtonInfoModel) => JSON.stringify(item))
        }
        .padding({bottom: '24vp', top: '12vp'})
        .margin({ left: '6vp', right: '6vp'})
        .listDirection(Axis.Vertical)
        .lanes(5)
      }
      .autoPlay(false)
      .itemSpace(0)
      .width('100%')
      .loop(false)
      .indicator(
        new DotIndicator()
          .itemWidth(8)
          .itemHeight(8)
          .selectedItemWidth(12)
          .selectedItemHeight(8)
          .color($r('sys.color.comp_foreground_primary'))
          .selectedColor('#ff4b37')
          .maxDisplayCount(3)
      )
      .displayCount(1)
      .margin({ top: '12vp', bottom: '12vp' })
    }
    .cardStyle()
  }
}