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
import { cropImage, getPixelMapByUri, joinImages } from 'image_operation';
import { DragListItemModel } from '../viewmodel/DragListItemModel';
import { DragListItem } from '../components/DragListItem';
import { RouteMap } from '../../common/constants/RouteMap';
import { CommonConstants } from '../../common/constants/CommonConstants';
import { ImageUtils } from '../../common/utils/ImageUtils';
import Logger from '../../common/utils/Logger';

interface RouterParams {
  imageUri: string[];
  from: string;
}


const STITCH_AREA_ID: string = 'STITCH_AREA_ID';

@Builder
export function StitchPageBuilder(name: string, param: Object) {
  StitchPage();
}

@Component
export struct StitchPage {
  @State stitchPixelMap: image.PixelMap | undefined = undefined;
  @State pixelMapLeft: image.PixelMap | undefined = undefined;
  @State pixelItemLeft: DragListItemModel = new DragListItemModel(undefined, 0);
  @State pixelItemRight: DragListItemModel = new DragListItemModel(undefined, 1);
  @State leftOffsetX: number = 0;
  @State leftOffsetY: number = 0;
  @State pixelMapRight: image.PixelMap | undefined = undefined;
  @State tabSelectedIndexes: number[] = [1];
  @Consume('pageRouter') pageRouter: NavPathStack;
  @State dragIndex: number = 0;
  private selectImg: string[] = [];
  private leftInfo: image.ImageInfo = {
    size: { height: 0, width: 0 },
    density: 0,
    stride: 0,
    pixelFormat: image.PixelMapFormat.UNKNOWN,
    alphaType: image.AlphaType.UNKNOWN,
    mimeType: '',
    isHdr: false
  };
  private rightInfo: image.ImageInfo = {
    size: { height: 0, width: 0 },
    density: 0,
    stride: 0,
    pixelFormat: image.PixelMapFormat.UNKNOWN,
    alphaType: image.AlphaType.UNKNOWN,
    mimeType: '',
    isHdr: false
  };

  async aboutToAppear(): Promise<void> {
    this.selectImg = (this.pageRouter.getParamByName(RouteMap.PIC_STITCH)[0] as RouterParams).imageUri;
    this.loadImage();
  }

  @Builder
  Header() {
    Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Row() {
        Image($r('app.media.back'))
          .objectFit(ImageFit.Cover)
          .width(40)
          .height(40)
          .onClick(() => {
            this.pageRouter.pop();
          });
        Text('编辑')
          .fontColor('rgba(0,0,0,0.9)')
          .fontSize(20)
          .fontFamily('HarmonyHeiTi')
          .fontWeight(FontWeight.Bold)
          .margin({ left: 8 });
      }
      .width('100%')
      .height(56)
      .padding({ left: 16 });
    }
    .height(CommonConstants.HEADER_HEIGHT);
  }

  build() {
    NavDestination() {
      Column() {
        this.Header();
        Column() {
          List() {
            ListItem() {
              DragListItem({ item: this.pixelItemLeft, index: this.dragIndex });
            }
            .height(CommonConstants.FULL_HEIGHT);

            ListItem() {
              DragListItem({ item: this.pixelItemRight, index: this.dragIndex });
            }
            .height(CommonConstants.FULL_HEIGHT);
          }
          .listDirection(Axis.Horizontal)
          .padding(16)
          .height(200)
          .margin({ top: 150 })
          .id(STITCH_AREA_ID)
          .width(CommonConstants.FULL_WIDTH)
          .onDrop((event: DragEvent, extraParams?: string) => {
            let insertIndex = JSON.parse(extraParams as string) as number;
            if (this.dragIndex !== insertIndex) {
              let tempPixelMap = ImageUtils.clonePixelMap(this.pixelItemRight.pixelMap as PixelMap);
              this.pixelItemRight.pixelMap = ImageUtils.clonePixelMap(this.pixelItemLeft.pixelMap as PixelMap);
              this.pixelItemLeft.pixelMap = ImageUtils.clonePixelMap(tempPixelMap);
            }
          });

          Row() {
            Image($r('app.media.all'))
              .width(32)
              .height(32);
          }
          .width('100%')
          .height(32)
          .padding({ left: 16 })
          .margin({ top: 20 });

          Row() {
            Image($r('app.media.up_down'))
              .width(64)
              .height(64);
            Image($r('app.media.left_right'))
              .width(64)
              .height(64)
              .margin({ left: 12 });
          }
          .width('100%')
          .height(64)
          .margin({ top: 12 })
          .padding({ left: 16 });

        }
        .layoutWeight(1);

        Column() {
          Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
            Button($r('app.string.cancel'))
              .width(54)
              .height(28)
              .fontSize(14)
              .fontColor(Color.Black)
              .backgroundColor('#0d000000')
              .padding({ left: 0, right: 0 })
              .onClick(() => {
                this.pageRouter.pop();
              });
            Image($r('app.media.add'))
              .width(40)
              .height(40)
              .fillColor('#99000000');
            Button($r('app.string.save'))
              .width(54)
              .height(28)
              .fontSize(14)
              .fontColor(Color.White)
              .backgroundColor('#0A59F7')
              .padding({ left: 0, right: 0 })
              .onClick(() => {
                this.confirmOrder();
              });
          }
          .width('100%')
          .height(28);
        }
        .width(CommonConstants.FULL_WIDTH)
        .padding({ left: 16, right: 16 })
        .height(28);
      }
      .height(CommonConstants.FULL_HEIGHT);
    }
    .height(CommonConstants.FULL_HEIGHT)
    .backgroundColor(CommonConstants.BACKGROUND_COLOR)
    .hideTitleBar(true)
    .padding({ bottom: 40, top: 40 });
  }

  async loadImage() {
    this.pixelItemLeft.pixelMap = await getPixelMapByUri(this.selectImg[0]);
    this.pixelItemRight.pixelMap = await getPixelMapByUri(this.selectImg[1]);
    if (!this.pixelItemLeft.pixelMap || !this.pixelItemRight.pixelMap) {
      return;
    }
    this.leftInfo = await this.pixelItemLeft.pixelMap.getImageInfo();
    this.rightInfo = await this.pixelItemRight.pixelMap.getImageInfo();
    let leftScale = this.getUIContext()
      .getComponentUtils()
      .getRectangleById(STITCH_AREA_ID)
      .size
      .width / this.leftInfo.size.width;
    let rightScale = this.getUIContext()
      .getComponentUtils()
      .getRectangleById(STITCH_AREA_ID)
      .size
      .width / this.rightInfo.size.width;
    this.pixelItemRight.pixelMap.scaleSync(rightScale, rightScale);
    this.pixelItemLeft.pixelMap.scaleSync(leftScale, leftScale);
    this.leftInfo = await this.pixelItemLeft.pixelMap.getImageInfo();
    this.rightInfo = await this.pixelItemRight.pixelMap.getImageInfo();
  }

  async confirmOrder() {
    try {
      if (!this.pixelItemLeft.pixelMap || !this.pixelItemRight.pixelMap) {
        return;
      }
      if (this.leftInfo.size.height >= this.rightInfo.size.height) {
        let cropY = (this.leftInfo.size.height - this.rightInfo.size.height) / 2;
        await cropImage(this.pixelItemLeft.pixelMap, 0, cropY, this.leftInfo.size.width, this.rightInfo.size.height);
      } else {
        let cropY = (this.rightInfo.size.height - this.leftInfo.size.height) / 2;
        await cropImage(this.pixelItemRight.pixelMap, 0, cropY, this.rightInfo.size.width, this.leftInfo.size.height);
      }
      let pixel = await joinImages([this.pixelItemLeft.pixelMap, this.pixelItemRight.pixelMap]);
      AppStorage.setOrCreate('orderImage', pixel);
      this.pageRouter.pushPathByName(RouteMap.ORDER_PAGE, '');
    } catch (e) {
      Logger.debug('stitch error', JSON.stringify(e));
    }
  }
}