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
import SocialSecurityData, { Category } from '../viewmodle/SocialSecurityData'
import SocialSecurityModel from '../viewmodle/SocialSecurityModel'
import { BuilderNameConstants } from '../../RouterModule/constants/RouterConstants'
import { RouterModule } from '../../RouterModule/utils/RouterModule'

@Builder
export function SocialSecurityBuilder() {
  SocialSecurityPage()
}

@Component
struct SocialSecurityPage {
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  pathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column() {
        this.headBuilder(SocialSecurityModel.getBillsData())
        this.centerBuilder(SocialSecurityModel.getBillsData().categories)
      }
    }
    .backButtonIcon($r('app.media.ic_public_arrow_left'))
    .title(this.titleBuilder($r('app.string.social_security_details')))
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
    .backgroundColor('#F1F3F5')
    .backgroundImage($r('app.media.social_background'))
    .backgroundImageSize({ width: '100%', height: 216 })
    .padding({ top: this.getUIContext().px2vp(this.topRectHeight) })
  }

  @Builder
  headBuilder(socialSecurityData: SocialSecurityData) {
    Column({ space: 16 }) {
      Row({ space: 16 }) {
        Image($r('app.media.avatar_wang'))
          .width(48)
          .height(48)
        Column({ space: 4 }) {
          Text($r('app.string.user'))
            .fontSize(16)
            .fontWeight(500)
            .fontColor(Color.White)
          Text($r('app.string.company'))
            .fontSize(14)
            .fontWeight(400)
            .fontColor('rgba(255, 255, 255, 0.6)')
        }
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')
      .height(72)
      .justifyContent(FlexAlign.Start)
      .padding({
        top: 12,
        bottom: 12,
        left: 16,
        right: 16
      })

      Column() {
        Row() {
          Column({ space: 8 }) {
            Text($r('app.string.account_status'))
              .fontSize(12)
              .fontWeight(400)
              .fontColor('rgba(11, 18, 26, 0.9)')
            Text(socialSecurityData.status ? $r('app.string.normal') : $r('app.string.discontinue_use'))
              .fontSize(16)
              .fontWeight(500)
              .fontColor('rgba(11, 18, 26, 0.9)')
          }
          .width(110)

          Column({ space: 8 }) {
            Text($r('app.string.personal_account'))
              .fontSize(12)
              .fontWeight(400)
              .fontColor('rgba(11, 18, 26, 0.9)')
            Text(`${socialSecurityData.account}`)
              .fontSize(16)
              .fontWeight(500)
              .fontColor('rgba(11, 18, 26, 0.9)')
          }
          .width(110)
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width(CommonConstants.FULL_PARENT)
        .height(CommonConstants.FULL_PARENT)
        .borderRadius(12)
        .backgroundColor(Color.White)
        .padding({ left: 19, right: 19 })
      }
      .width(CommonConstants.FULL_PARENT)
      .height(70)
      .padding({ left: 16, right: 16 })
    }
    .onClick(() => {
      this.getUIContext().getPromptAction().showToast({
        message: $r('app.string.toast')
      })
    })
    .width(CommonConstants.FULL_PARENT)
    .height('150vp')
  }

  @Builder
  centerBuilder(categories: Category[]) {
    Column() {
      ForEach(categories, (item: Category) => {
        Row() {
          Row({ space: 17 }) {
            Image(item.icon)
              .width(24)
              .height(24)
            Text(`${item.title}`)
              .fontSize(this.getUIContext().px2vp(16 * 3.5))
              .fontWeight(500)
          }
          .margin({ top: this.getUIContext().px2vp(8 * 3.5) })
          .justifyContent(FlexAlign.Start)

          Row({ space: 4 }) {
            Text(`${item.money}`)
              .fontSize(this.getUIContext().px2vp(14 * 3.5))
              .fontWeight(400)
              .fontColor('rgba(0, 0, 0, 0.6)')
            Image($r('app.media.arrow'))
              .width(12)
              .height(24)
          }
          .opacity(0.5)
          .margin({ top: this.getUIContext().px2vp(8 * 3.5) })
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width(CommonConstants.FULL_PARENT)
        .height('50vp')
        .padding({ left: 12, right: 12 })
        .onClick(() => {
          this.getUIContext().getPromptAction().showToast({
            message: $r('app.string.toast')
          })
        })
      }, (item: Category) => JSON.stringify(item))
    }
    .justifyContent(FlexAlign.Start)
    .width(this.getUIContext().px2vp(328 * 3.5))
    .height(this.getUIContext().px2vp(104 * 3.5))
    .margin({ top: this.getUIContext().px2vp(21 * 3.5) })
    .backgroundColor(Color.White)
    .borderRadius(this.getUIContext().px2vp(12 * 3.5))
  }

  @Builder
  titleBuilder(title: ResourceStr) {
    Text(title)
      .fontSize(this.getUIContext().px2vp(20 * 3.5))
      .width(CommonConstants.FULL_PARENT)
      .margin({ top: this.getUIContext().px2vp(14.5 * 3.5), left: this.getUIContext().px2vp(8 * 3.5) })
      .fontColor(Color.White)
      .fontWeight(700)
      .opacity(0.9)
  }
}


const builderName = BuilderNameConstants.socialSecurity;
if (!RouterModule.getBuilder(builderName)) {
  const builder: WrappedBuilder<[object]> = wrapBuilder(SocialSecurityBuilder);
  RouterModule.registerBuilder(builderName, builder);
}
