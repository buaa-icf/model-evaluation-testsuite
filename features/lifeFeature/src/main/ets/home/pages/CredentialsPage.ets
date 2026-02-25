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

import { image } from '@kit.ImageKit';
import { CallbackParam, CardRecognition, CardType } from '@kit.VisionKit'
import fs from '@ohos.file.fs';
import { BuilderNameConstants } from '../../RouterModule/constants/RouterConstants';
import { RouterModule } from '../../RouterModule/utils/RouterModule';

@Builder
export function CredentialsBuilder() {
  CredentialsPage()
}

function cardTypeString(cardType: CardType): ResourceStr {
  switch (cardType) {
    case 1:
      return $r('app.string.id_card');
    case 2:
      return $r('app.string.bank_card');
    case 3:
      return $r('app.string.passport');
    case 4:
      return $r('app.string.passport');
    case 5:
      return $r('app.string.passport');
    default:
      return $r('app.string.unknown');
  }
}

@Component
struct CredentialsPage {
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  @Provide cardDataSource: Record<string, string>[] = [];
  @State chooseImage: PixelMap | undefined = undefined;
  @State dataValues: string = '';
  @State name: string = '';
  @State idNumber: string = '';
  @State cardType: ResourceStr = '';
  @State isClicked: boolean = false;
  pathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column({ space: 16 }) {
        Row({ space: 17 }) {
          Image($r('app.media.take_photo'))
            .width(24)
            .height(24)
          Text($r('app.string.scan_upload'))
            .fontSize(14)
            .fontWeight(400)
            .fontColor('rgba(0, 0, 0, 0.9)')
        }
        .width('100%')
        .height(48)
        .borderRadius(16)
        .justifyContent(FlexAlign.Center)
        .backgroundColor(Color.White)
        .margin({ top: 8 })
        .onClick(() => {
          this.isClicked = true
        })

        Column() {
          Row() {
            Text($r('app.string.person_name'))
              .textFancy()
              .width(34)
            Column() {
              TextInput({ placeholder: $r('app.string.enter_person_name'), text: this.name })
                .fontColor('rgba(0, 0, 0, 0.9)')
                .fontSize(14)
                .fontWeight(400)
                .placeholderColor('rgba(0, 0, 0, 0.4)')
                .placeholderFont({ size: 14, weight: 400 })
                .backgroundColor(Color.White)
                .textAlign(TextAlign.Start)
                .onChange((value: string) => {
                  this.name = value
                })
            }
            .layoutWeight(1)

          }
          .width('100%')
          .height(52)

          Divider()
            .strokeWidth(0.5)
            .color($r('sys.color.mask_fourth'))

          Row() {
            Text($r('app.string.card_type'))
              .textFancy()
              .width(60)
            Column() {
              TextInput({ placeholder: $r('app.string.unknown'), text: this.cardType })
                .fontColor('rgba(0, 0, 0, 0.9)')
                .fontSize(14)
                .fontWeight(400)
                .placeholderColor('rgba(0, 0, 0, 0.4)')
                .placeholderFont({ size: 14, weight: 400 })
                .backgroundColor(Color.White)
                .textAlign(TextAlign.Start)
                .onChange((value: string) => {
                  this.cardType = value
                })
                .width('100%')
            }
            .layoutWeight(1)
          }
          .width('100%')
          .height(52)

          Divider()
            .strokeWidth(0.5)
            .color($r('sys.color.mask_fourth'))

          Row() {
            Text($r('app.string.card_id'))
              .textFancy()
              .width(60)
            Column() {
              TextInput({ placeholder: $r('app.string.enter_card_id'), text: this.idNumber })
                .fontColor('rgba(0, 0, 0, 0.9)')
                .fontSize(14)
                .fontWeight(400)
                .placeholderColor('rgba(0, 0, 0, 0.4)')
                .placeholderFont({ size: 14, weight: 400 })
                .backgroundColor(Color.White        )
                .textAlign(TextAlign.Start)
                .onChange((value: string) => {
                  this.idNumber = value
                })
                .width('100%')
            }
            .layoutWeight(1)
          }
          .width('100%')
          .height(52)
        }
        .width('100%')
        .height(156)
        .borderRadius(16)
        .backgroundColor(Color.White)
        .padding({ left: 16, right: 16 })

        if (this.isClicked) {
          CardRecognition({
            // 此处选择身份证类型作为示例 AUTO为自动识别
            supportType: CardType.CARD_ID,
            callback: (async (params: CallbackParam) => {
              if (params.code) {
                this.isClicked = false
              }
              let file = fs.openSync(params.cardInfo?.back.originalImageUri, fs.OpenMode.READ_ONLY)
              let imageSource = image.createImageSource(file.fd)
              this.chooseImage = await imageSource.createPixelMap()
              if (params.cardInfo?.front !== undefined && params.cardType) {
                this.cardDataSource.push(params.cardInfo?.front);
                this.cardType = cardTypeString(params.cardType)
                this.name = this.cardDataSource[0].name;
                this.idNumber = this.cardDataSource[0].idNumber;
              }
            })
          })
            .opacity(0)
        }
      }
      .width('100%')
      .height('100%')
      .padding({ left: 16, right: 16 })
    }
    .title($r('app.string.scan_document'))
    .backgroundColor('#F1F3F5')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
    .padding({ top: this.getUIContext().px2vp(this.topRectHeight) })
  }
}

const builderName = BuilderNameConstants.credentials;
if (!RouterModule.getBuilder(builderName)) {
  const builder: WrappedBuilder<[object]> = wrapBuilder(CredentialsBuilder);
  RouterModule.registerBuilder(builderName, builder);
}

@Extend(Text)
function textFancy() {
  .fontColor('rgba(0, 0, 0, 0.9)')
  .fontSize(14)
  .fontWeight(400)
  .textAlign(TextAlign.Start)
}

