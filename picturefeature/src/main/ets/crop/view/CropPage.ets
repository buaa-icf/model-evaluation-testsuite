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


import { CanvasPoint, ComponentSize, CropSizeModel } from '../viewmodel/CropSizeModel';
import { window } from '@kit.ArkUI';
import { image } from '@kit.ImageKit';
import { cropImage, rotateImage } from 'image_operation';
import { filtersData, filterTypeArr } from '../mock/FiltersData';
import { FilterImageItem, FilterType } from '../viewmodel/FilterImageItem';
import { brightImageFilter, grayImageFilter, pinkColorFilter } from '../utils/FilterUtils';
import { FilterItem } from '../components/FilterItem';
import { cropSizeArr } from '../mock/CropData';
import { CommonConstants } from '../../common/constants/CommonConstants';
import { RouteMap } from '../../common/constants/RouteMap';
import { ImageUtils } from '../../common/utils/ImageUtils';
import { ImageConstants } from '../../common/constants/ImageConstants';

@Builder
export function CropPageBuilder(name: string, param: Object) {
  CropPage();
}

interface RouterParams {
  imageUri: string;
  from: string;
}

@Component
export struct CropPage {
  @Consume('pageRouter') pageRouter: NavPathStack;
  @State pixelMap: PixelMap | undefined = undefined;
  @State rawPixelMap: PixelMap | undefined = undefined;
  @State imageHeight: number = 1;
  @State imageWidthTrans: number = 1;
  @State imageHeightTrans: number = 1;
  @State imageWidth: number = 1;
  @State fromPath: string = '';
  @State filters: FilterImageItem[] = [];
  @State activeEditType: string = '滤镜';
  @State activeFilterType: FilterType = FilterType.ORIGIN;
  private imageScale: number = 1;
  private canvasSize: ComponentSize = { width: 0, height: 0 };
  private sizeArr: CropSizeModel[] = cropSizeArr;
  private waterMarkContext: CanvasRenderingContext2D = new CanvasRenderingContext2D(new RenderingContextSettings(true));
  private editTypes = filterTypeArr;

  async aboutToAppear(): Promise<void> {
    window.getLastWindow(this.getUIContext().getHostContext()).then((windowStage: window.Window) => {
      windowStage.setWindowPrivacyMode(true);
    });
    this.filters = filtersData;
    let navParams: RouterParams[] = this.pageRouter.getParamByName(RouteMap.PIC_CROP) as RouterParams[];
    this.fromPath = navParams[0].from;
    this.loadImage(navParams[0].imageUri);
  }

  aboutToDisappear(): void {
    this.filters = [];
    window.getLastWindow(this.getUIContext().getHostContext()).then((windowStage: window.Window) => {
      windowStage.setWindowPrivacyMode(false);
    });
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
        Text(this.fromPath === 'crop' ? '照片裁剪' : '照片精修')
          .fontWeight(CommonConstants.FONT_WEIGHT_SEMIBOLD)
          .fontSize(CommonConstants.COMMON_FONTSIZE)
          .fontColor(CommonConstants.FONT_COLOR)
          .height(24)
          .margin({ left: 8 });
      }
      .width(190);

      Image($r('app.media.save'))
        .width(40)
        .height(40)
        .onClick(() => {
          AppStorage.setOrCreate('orderImage', this.pixelMap);
          this.pageRouter.pushPathByName(RouteMap.ORDER_PAGE, '');
        });
    }
    .padding({ left: 24, right: 24 })
    .height(CommonConstants.HEADER_HEIGHT);
  }

  @Builder
  CustomButton(icon: Resource, label: string, callback: (event: ClickEvent) => void) {
    Button() {
      Row() {
        Image(icon)
          .width(CommonConstants.ICON_WIDTH)
          .height(CommonConstants.ICON_WIDTH)
          .margin({ right: 8 });
        Text(label)
          .fontColor(Color.Black);
      };
    }
    .width('40%')
    .height(40)
    .buttonStyle(ButtonStyleMode.NORMAL)
    .onClick((event: ClickEvent) => {
      callback(event);
    });
  }

  @Builder
  CropOperationBar() {
    Column() {
      Row() {
        Text('选择裁剪大小')
          .fontSize(12)
          .fontColor(Color.Gray)
          .margin({ top: 20 });
      }
      .width(CommonConstants.FULL_WIDTH)
      .alignItems(VerticalAlign.Top);

      Scroll() {
        Row() {
          ForEach(this.sizeArr, (item: CropSizeModel) => {
            Column() {
              Text(item.name)
                .fontSize(14)
                .fontWeight(FontWeight.Medium);
              Text(item.description)
                .fontSize(12)
                .fontColor(Color.Gray);
            }
            .justifyContent(FlexAlign.SpaceAround)
            .width(80)
            .height(50)
            .borderWidth(1)
            .borderRadius(4)
            .margin({ right: 8 })
            .borderColor($r('sys.color.comp_background_focus'))
            .onClick(async () => {
              if (item.name !== '一寸') {
                return;
              }
              await this.handleCropImage();
            });
          });
        }
        .height(70);
      }
      .scrollBar(BarState.Off)
      .scrollable(ScrollDirection.Horizontal);

      Row() {
        this.CustomButton($r('app.media.reset'), '重置', (event: ClickEvent) => {
          this.pixelMap = ImageUtils.clonePixelMap(this.rawPixelMap as PixelMap);
          this.drawImage();
        });
        this.CustomButton($r('app.media.rotate'), '旋转', async (event: ClickEvent) => {
          await rotateImage(this.pixelMap, CommonConstants.CLOCK_WISE);
          this.drawImage();
        });
      }
      .margin({ top: 20 })
      .width(CommonConstants.FULL_WIDTH)
      .justifyContent(FlexAlign.SpaceEvenly);
    }
    .width(CommonConstants.FULL_WIDTH)
    .padding({ left: 16, right: 16 })
    .height(240);
  }

  @Builder
  EditOperationBar() {
    Column() {
      Scroll() {
        Row({ space: 10 }) {
          ForEach(this.filters, ((filter: FilterImageItem) => {
            FilterItem({ filter: filter, activeFilterType: this.activeFilterType })
              .onClick(() => {
                this.handleFilter(filter.type);
              });
          }));
        };
      }
      .scrollable(ScrollDirection.Horizontal)
      .height(150);

      Flex({ justifyContent: FlexAlign.SpaceBetween }) {
        ForEach(this.editTypes, (item: string) => {
          Text(item)
            .fontWeight(item === this.activeEditType ? FontWeight.Bold : FontWeight.Normal)
            .padding({ bottom: 6 })
            .fontSize(14)
            .fontColor(item === this.activeEditType ? '#0a59f7' : Color.Gray)
            .borderColor('#0a59f7')
            .borderWidth({ bottom: item === this.activeEditType ? 3 : 0 });
        });
      }
      .padding({ top: 20 })
      .borderWidth({ top: 1 })
      .borderColor('#319f9f9f')
      .height(150)
      .width(`calc(${CommonConstants.FULL_WIDTH} - 40vp)`);
    }
    .width(CommonConstants.FULL_WIDTH)
    .height(300);
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceBetween }) {
        this.Header();
        Canvas(this.waterMarkContext)
          .id(ImageConstants.WATERMARK_BOX_ID)
          .width(CommonConstants.FULL_WIDTH)
          .height(CommonConstants.FULL_HEIGHT)
          .onReady(() => {
            this.addWaterMark();
          })
          .parallelGesture(
            GestureGroup(
              GestureMode.Exclusive,
              PinchGesture()
                .onActionStart((event: GestureEvent) => {
                })
                .onActionUpdate((event: GestureEvent) => {
                  this.transformCanvasScale(event.scale, event.pinchCenterX, event.pinchCenterY);
                })
                .onActionEnd((event: GestureEvent) => {
                })
                .onActionCancel(() => {
                }),
              PanGesture({ distance: 1 })
                .onActionStart((event: GestureEvent) => {
                })
                .onActionUpdate((event: GestureEvent) => {
                  this.drawImage(event.offsetX, event.offsetY);
                })
                .onActionEnd((event: GestureEvent) => {
                })
                .onActionCancel(() => {
                }),
            )
          );

        if (this.fromPath === 'crop') {
          this.CropOperationBar();
        } else {
          this.EditOperationBar();
        }
      }
      .height(CommonConstants.FULL_HEIGHT)
      .width(CommonConstants.FULL_WIDTH);
    }
    .height(CommonConstants.FULL_HEIGHT)
    .hideTitleBar(true)
    .padding({ bottom: 40, top: 40 });
  }

  async initFilterImages() {
    this.filters = await Promise.all(this.filters.map((item): Promise<FilterImageItem | undefined> => {
      return (async () => {
        if (!this.rawPixelMap) {
          return undefined;
        }
        switch (item.type) {
          case FilterType.ORIGIN:
            item.pixelImage = this.rawPixelMap;
            break;
          case FilterType.PINK:
            item.pixelImage = await pinkColorFilter(this.rawPixelMap);
            break;
          case FilterType.GRAY_FILTER:
            item.pixelImage = await grayImageFilter(this.rawPixelMap);
            break;
          case FilterType.BRIGHT_FILTER:
            item.pixelImage = await brightImageFilter(this.rawPixelMap);
            break;
          default:
            break;
        }
        return item;
      })();
    })) as FilterImageItem[];
  }

  async handleFilter(type: FilterType) {
    if (!this.rawPixelMap) {
      return;
    }
    this.activeFilterType = type;
    switch (type) {
      case FilterType.ORIGIN:
        this.pixelMap = this.rawPixelMap;
        break;
      case FilterType.PINK:
        this.pixelMap = await pinkColorFilter(this.rawPixelMap);
        break;
      case FilterType.GRAY_FILTER:
        this.pixelMap = await grayImageFilter(this.rawPixelMap);
        break;
      case FilterType.BRIGHT_FILTER:
        this.pixelMap = await brightImageFilter(this.rawPixelMap);
        break;
      default:
        break;
    }
    this.drawImage();
  }

  loadImage(uri: string) {
    let imageBuffer = ImageUtils.getBufferByUri(uri);
    let imageSource: image.ImageSource = image.createImageSource(imageBuffer);
    imageSource.getImageInfo((err, value) => {
      this.canvasSize = this.getComponentSize(ImageConstants.WATERMARK_BOX_ID);
      if (err) {
        return;
      }
      this.imageHeight = Math.round(value.size.height * 1);
      this.imageWidth = Math.round(value.size.width * 1);
      let desiredSize: image.Size = {
        height: this.imageHeight,
        width: this.imageWidth
      };

      let opts: image.DecodingOptions = {
        editable: true,
        desiredSize
      };
      imageSource.createPixelMap(opts, async (err, pixelMap) => {
        if (err) {
          return;
        }
        let widthScale = this.canvasSize.width / this.imageWidth;
        let heightScale = this.canvasSize.height / this.imageHeight;
        this.imageScale = Math.min(widthScale, heightScale);
        this.imageHeightTrans = this.imageHeight * this.imageScale;
        this.imageWidthTrans = this.imageWidth * this.imageScale;
        this.waterMarkContext.transform(this.imageScale, 0, 0, this.imageScale, 0, 0);
        this.pixelMap = ImageUtils.clonePixelMap(pixelMap);
        this.rawPixelMap = ImageUtils.clonePixelMap(pixelMap);
        if (this.fromPath === 'edit') {
          this.initFilterImages();
        }
        this.drawImage();
      });
    });
  }

  addWaterMark() {
    this.setWaterMarkStyle();
  }

  setWaterMarkStyle() {
    this.waterMarkContext.beginPath();
    this.waterMarkContext.font = `宋体 ${100 / this.imageScale}px}`;
    this.waterMarkContext.textBaseline = 'top';
    this.waterMarkContext.fillStyle = '#80b2bec3';
    this.waterMarkContext.rotate(Math.PI / 180 * 30);
    this.waterMarkContext.fillText('xx相机专用水印\n保存图片后无水印', 100 / this.imageScale, 100 / this.imageScale);
    this.waterMarkContext.rotate(-Math.PI / 180 * 30);
    this.waterMarkContext.closePath();
  }

  getComponentSize(id: string): ComponentSize {
    return this.getUIContext().getComponentUtils().getRectangleById(id).size;
  }

  transformCanvasScale(scale: number, x: number, y: number) {
    this.waterMarkContext.clearRect(0, 0, this.canvasSize.width, this.canvasSize.height);
    this.waterMarkContext.transform(scale, 0, 0, scale, 0, 0);
    this.waterMarkContext.drawImage(this.pixelMap, this.getUIContext().px2vp(x), this.getUIContext().px2vp(y));
  }

  drawImage(offsetX?: number, offsetY?: number) {
    let point =
      this.getCenterPoint(this.canvasSize.width, this.canvasSize.height, this.imageWidthTrans, this.imageHeightTrans);
    if (offsetX && offsetY) {
      point.x += offsetX;
      point.y += offsetY;
    }
    this.waterMarkContext.clearRect(0, 0, this.canvasSize.width, this.canvasSize.height);
    this.waterMarkContext.drawImage(this.pixelMap, this.getUIContext().px2vp(point.x),
      this.getUIContext().px2vp(point.y));
    this.addWaterMark();
  }

  getCenterPoint(canvasWidth: number, canvasHeight: number, imageWidth: number,
    imageHeight: number): CanvasPoint {
    return { x: Math.floor((canvasWidth - imageWidth) / 2), y: Math.floor((canvasHeight - imageHeight) / 2) };
  }

  async handleCropImage() {
    const cropWidth = Math.floor(this.imageHeight * 0.75);
    const cropHeight = this.imageHeight;
    await cropImage(this.pixelMap, Math.floor((this.imageWidth - cropWidth) / 2), 0, cropWidth, cropHeight);
    this.imageWidth = cropWidth;
    this.drawImage();
    return;
  }
}