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

import { webview } from '@kit.ArkWeb'
import { BuilderNameConstants } from '../../RouterModule/constants/RouterConstants';
import { RouterModule } from '../../RouterModule/utils/RouterModule';

@Builder
export function ResidencePermitBuilder() {
  ResidencePermitPage()
}

@Component
export struct ResidencePermitPage {
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  pathStack: NavPathStack = new NavPathStack()
  webController: webview.WebviewController = new webview.WebviewController()

  build() {
    NavDestination() {
      Column() {
        Row() {
          Row(){
            Image($r('app.media.pic1'))
              .width(82)
              .height(52)
              .borderRadius(8)
              .margin({ left: 12 })
            Text($r('app.string.residence_permit_management'))
              .fontSize(16)
              .fontWeight(500)
              .margin({ left: 16 })
          }
          Image($r('app.media.arrow'))
            .width(12)
            .height(24)
        }
        .width('100%')
        .height(84)
        .borderRadius(16)
        .margin({ top: 30 })
        .justifyContent(FlexAlign.SpaceBetween)
        .padding({ left: 12, right: 12 })
        .backgroundColor('#FFFFFF')

        Text($r('app.string.service_processing'))
          .fontSize(18)
          .fontWeight(700)
          .margin({ top: 24 })

        Row() {
          Row(){
            Image($r('app.media.pic2'))
              .width(82)
              .height(52)
              .borderRadius(8)
              .margin({ left: 12 })
            Text($r('app.string.residential_registration'))
              .fontSize(16)
              .fontWeight(500)
              .margin({ left: 16 })
          }
          Image($r('app.media.arrow'))
            .width(12)
            .height(24)
        }
        .width('100%')
        .height(84)
        .borderRadius(16)
        .margin({ top: 8 })
        .justifyContent(FlexAlign.SpaceBetween)
        .padding({ left: 12, right: 12 })
        .backgroundColor('#FFFFFF')

        Row() {
          Row() {
            Image($r('app.media.pic3'))
              .width(82)
              .height(52)
              .borderRadius(8)
              .margin({ left: 12 })
            Text($r('app.string.other_processing'))
              .fontSize(16)
              .fontWeight(500)
              .margin({ left: 16 })
          }

          Image($r('app.media.arrow'))
            .width(12)
            .height(24)
        }
        .width('100%')
        .height(84)
        .borderRadius(16)
        .margin({ top: 12 })
        .justifyContent(FlexAlign.SpaceBetween)
        .padding({ left: 12, right: 12 })
        .backgroundColor('#FFFFFF')
      }
      .padding({ left: 16, right: 16 })
      .alignItems(HorizontalAlign.Start)
    }
    .backButtonIcon($r('app.media.ic_public_back'))
    .backgroundColor('#F1F3F5')
    .title($r('app.string.residence_permit_application'))
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
    .padding({ top: this.getUIContext().px2vp(this.topRectHeight) })
  }
}

const builderName = BuilderNameConstants.residencePermit;
if (!RouterModule.getBuilder(builderName)) {
  const builder: WrappedBuilder<[object]> = wrapBuilder(ResidencePermitBuilder);
  RouterModule.registerBuilder(builderName, builder);
}

