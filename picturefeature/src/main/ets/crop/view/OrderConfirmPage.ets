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

import { savePixelMapToGalleryBySaveButton } from 'image_operation';
import { CommonConstants } from '../../common/constants/CommonConstants';

@Extend(Column)
function cardStyle() {
  .borderRadius(12)
  .backgroundColor(CommonConstants.BACKGROUND_COLOR_WHITE)
  .width('calc(100% - 36vp)')
  .margin({ top: 12 })
  .alignItems(HorizontalAlign.Start)
  .justifyContent(FlexAlign.Start)
  .padding(12);
}

@Extend(Text)
function cardTitleStyle() {
  .fontSize(14)
  .fontWeight(FontWeight.Bold);
}

@Builder
export function OrderConfirmPageBuilder(name: string, param: Object) {
  OrderConfirmPage();
}

@Component
export struct OrderConfirmPage {
  @Consume('pageRouter') pageRouter: NavPathStack;
  @State pixelMap: PixelMap | undefined = undefined;

  async aboutToAppear(): Promise<void> {
    this.pixelMap = AppStorage.get('orderImage');
  }

  @Builder
  Header() {
    Row() {
      Image($r('app.media.back'))
        .width(40)
        .height(40)
        .onClick(() => {
          this.pageRouter.pop();
        });

      Text('订单确认')
        .fontColor('rgba(0,0,0,0.9)')
        .fontSize(18)
        .fontFamily('HarmonyHeiTi')
        .fontWeight(FontWeight.Bold)
        .margin({ left: 8 });
    }
    .width('100%')
    .height(56)
    .padding({ left: 16 });
  }

  build() {
    NavDestination() {
      this.Header();
      Column() {
        Column() {
          Text('高清精修图预览')
            .cardTitleStyle();
          Divider()
            .margin({ top: 8 });
          Row() {
            Image(this.pixelMap)
              .height(200)
              .objectFit(ImageFit.Contain)
              .margin({ top: 12 });
          }
          .width(CommonConstants.FULL_WIDTH)
          .justifyContent(FlexAlign.Center);
        }
        .cardStyle();
      }
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Start)
      .width(CommonConstants.FULL_WIDTH)
      .layoutWeight(1);

      Flex({ justifyContent: FlexAlign.SpaceAround, alignItems: ItemAlign.Center }) {
        SaveButton({ text: SaveDescription.SAVE_TO_GALLERY })
          .fontSize(14)
          .width(`40%`)
          .backgroundColor('#f2f2f2')
          .height(40)
          .fontColor(Color.Black)
          .onClick((event: ClickEvent, result: SaveButtonOnClickResult) => {
            if (result === SaveButtonOnClickResult.SUCCESS) {
              savePixelMapToGalleryBySaveButton(this, this.pixelMap);
              this.pageRouter.clear();
            } else {
              this.getUIContext().getPromptAction().showToast({ message: '设置权限失败！' });
            }
          });
        Button('￥9.99 保存电子照')
          .width(`40%`)
          .fontSize(14)
          .onClick((event: ClickEvent) => {

          });
      }
      .height(80)
      .width(`calc(100% - ${this.getUIContext().px2vp(16)}vp)`);
    }
    .hideTitleBar(true)
    .backgroundColor(CommonConstants.BACKGROUND_COLOR)
    .padding({ top: 30, bottom: 20 });
  }
}