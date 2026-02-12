/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

@Builder
export function GlobalTitle(tex: string, pageStack: NavPathStack) {
  Column() {
    Flex({ direction: FlexDirection.Row }) {
      Image($r('app.media.ic_back'))
        .height('10%')
        .aspectRatio(1)
        .width('10%')
        .onClick(() => {
          pageStack.pop();
        })

      Flex({ justifyContent: FlexAlign.Center }) {
        Text(tex)
          .fontSize(20)
      }

      Image($r('app.media.icon_more_dark_theme'))
        .height('10%')
        .aspectRatio(1)
        .width('10%')
    }
    .height('24vp')
    .width('100%')
    .margin({ bottom: '18vp' })
  }
  .width('100%')
  .padding({ top: '12vp', bottom: '12vp', left: '8' })
}

@Component
export struct MyCardCase {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  controller: TextInputController = new TextInputController();

  @Builder
  Title(tex: string) {
    Column() {
      Flex({ direction: FlexDirection.Row }) {
        Image($r('app.media.ic_back'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
          .onClick(() => {
            this.pageStack.pop();
          })

        Flex({ justifyContent: FlexAlign.Center }) {
          Text(tex)
            .fontSize(25)
        }

        Image($r('app.media.icon_more_dark_theme'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
      }
      .height('24vp')
      .width('100%')
      .margin({ bottom: '18vp' })
    }
    .width('100%')
    .padding({ top: '12vp', bottom: '12vp', left: '8' })
  }

  @Builder
  SearchTitle() {
    Row({ space: 10 }) {
      TextInput({ placeholder: '', controller: this.controller })
        .height(36)
        .width('70%')
        .margin({ left: '25vp' })

      Button('兑换')
        .height(30)
        .width(60)
        .onClick(() => {
        })
    }
    .width('100%')
    .padding({ top: '12vp', bottom: '12vp' })
  }

  build() {
    NavDestination() {
      Column() {
        GlobalTitle('我的卡包', this.pageStack)
        Flex({ direction: FlexDirection.Column }) {
          this.SearchTitle()
          Row({ space: 10 }) {
            Image($r('app.media.subway'))
              .height(30)
              .width(30)

            Text('地铁电子票')
              .height(30)
              .width('60%')

            Image($r('app.media.novel_page_ad_arrow'))
              .height(30)
              .width(30)
          }
          .width('90%')
          .padding({ top: '12vp', bottom: '12vp' })
          .justifyContent(FlexAlign.SpaceEvenly)
          .onClick(() => {
          })

          Divider().color(Color.Grey).width('90%').alignSelf(ItemAlign.Center)

          Row({ space: 10 }) {
            Image($r('app.media.subway'))
              .height(30)
              .width(30)

            Text('地铁优惠券')
              .height(30)
              .width('60%')

            Image($r('app.media.novel_page_ad_arrow'))
              .height(30)
              .width(30)
          }
          .width('90%')
          .padding({ top: '12vp', bottom: '12vp' })
          .justifyContent(FlexAlign.SpaceEvenly)
        }
      }
      .align(Alignment.Center)
      .padding({ top: this.topRectHeight })
    }.hideTitleBar(true)
  }
}