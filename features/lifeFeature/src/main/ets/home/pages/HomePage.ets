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

import { CommonConstants } from '../../common'
import mainViewModel from '../viewmodel/MainViewModel'
import ItemData from '../viewmodel/ItemData'
import { UtilTools } from '../util/UtilTools'
import { GlobalContext } from '../util/GlobalContext'
import { scanBarcode, scanCore } from '@kit.ScanKit';
import { image } from '@kit.ImageKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { BuilderNameConstants, RouterNameConstants, buildRouterModel, RouterModule } from '../../routerModule'

let context = getContext(this)

@Builder
export function HomePageBuilder() {
  HomePage()
}

@Component
export struct HomePage {
  @Prop homePageStack: NavPathStack
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  aboutToAppear(): void {
    UtilTools.getIns().creatQR().then((px: image.PixelMap | undefined) => {
      if (px) {
        GlobalContext.getContext().setObject('px', px)
      }
    })
  }

  build() {
    Navigation(this.homePageStack) {
      Scroll() {
        Column() {
          Column() {
            Row() {
              this.searchBuilder()
            }
            .margin({ top: this.getUIContext().px2vp(10 * 3.5) })

            Row() {
              this.firstGridBuilder(mainViewModel.getFirstGridData())
            }
          }

          Column() {
            this.textBuilder($r('app.string.work'))
            this.secondGridBuilder(mainViewModel.getSecondGridData())
            this.textBuilder($r('app.string.themes'))
            this.thirdGridBuilder(mainViewModel.getThirdGridData())
          }
          .alignItems(HorizontalAlign.Start)
          .height('100%')
          .margin({ top: this.getUIContext().px2vp(28 * 3.5) })
          .backgroundColor(Color.White)
          .borderRadius(this.getUIContext().px2vp(16 * 3.5))
        }
      }
      .height(CommonConstants.FULL_PARENT)
      .scrollBar(BarState.Off)
      .padding({ top: this.getUIContext().px2vp(this.topRectHeight) })
    }
    .hideTitleBar(true)
    .backgroundImage($r('app.media.background'))
    .backgroundImageSize(ImageSize.Contain)
  }

  @Builder
  searchBuilder() {
    Row() {
      Row({ space: 2 }) {
        Image($r('app.media.ic_public_gps'))
          .width(this.getUIContext().px2vp(24 * 3.5))
          .height(this.getUIContext().px2vp(24 * 3.5))
        Text($r('app.string.city'))
          .fontSize(18)
          .fontColor(Color.White)
          .fontWeight(400)
      }

      Search({ placeholder: $r('app.string.search') })
        .placeholderColor(Color.White)
        .searchIcon({ src: $r('app.media.ic_public_input_search') })
        .width(this.getUIContext().px2vp(248 * 3.5))
        .height(this.getUIContext().px2vp(40 * 3.5))
        .margin({ left: this.getUIContext().px2vp(14 * 3.5) })
        .backgroundColor('rgba(255, 255, 255, 0.1)')
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width(CommonConstants.FULL_PARENT)
    .padding({ left: 16, right: 16 })
  }

  @Builder
  firstGridBuilder(items: ItemData[]) {
    Row() {
      ForEach(items, (item: ItemData) => {
        Column() {
          Image(item.img)
            .width(this.getUIContext().px2vp(48 * 3.5))
            .height(this.getUIContext().px2vp(48 * 3.5))
          Text(item.title)
            .fontSize(16)
            .fontWeight(400)
            .fontColor(Color.White)
            .margin({ top: this.getUIContext().px2vp(8 * 3.5) })
        }
        .width('25%')
        .onClick(() => {
          switch (item.name) {
            case 'scan':
              let options: scanBarcode.ScanOptions = {
                scanTypes: [scanCore.ScanType.ALL],
                enableMultiMode: true,
                enableAlbum: true
              };
              // 可调用getContext接口获取当前页面关联的UIAbilityContext
              if (canIUse("SystemCapability.Multimedia.Scan.ScanBarcode")) {
                scanBarcode.startScanForResult(context, options).then((result: scanBarcode.ScanResult) => {
                  // 收到扫码结果后返回
                  hilog.info(0x0001, '[Scan CPSample]',
                    `Succeeded in getting ScanResult by promise with options, result is ${JSON.stringify(result)}`);
                }).catch((error: BusinessError) => {
                  hilog.error(0x0001, '[Scan CPSample]',
                    `Failed to get ScanResult by promise with options. Code:${error.code}, message: ${error.message}`);
                });
              } else {
                this.getUIContext().getPromptAction().showToast({
                  message: '当前设备不支持扫码功能',
                  duration: 3000
                });
              }
              break;
            case 'Code':
              UtilTools.getIns().creatQR().then((px: image.PixelMap | undefined) => {
                if (px) {
                  GlobalContext.getContext().setObject('px', px)
                }
              })
              buildRouterModel(RouterNameConstants.ENTRY_HAP, BuilderNameConstants.homePage + '_' + item.name)
              break
            case 'Credentials':
              buildRouterModel(RouterNameConstants.ENTRY_HAP, BuilderNameConstants.homePage+ '_' + item.name)
              break
          }
        })
      }, (item: ItemData) => JSON.stringify(item))
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width('100%')
    .padding({ top: 25})
  }

  @Builder
  secondGridBuilder(items: ItemData[]) {
    Grid() {
      ForEach(items, (item: ItemData) => {
        GridItem() {
          Column() {
            Image(item.img)
              .width(this.getUIContext().px2vp(24 * 3.5))
              .height(this.getUIContext().px2vp(24 * 3.5))
            Text(item.title)
              .fontSize(this.getUIContext().px2vp(12 * 3.5))
              .margin({ top: '8vp' })
              .fontWeight(400)
          }
        }
        .onClick(() => {
          if (item.name === 'More' || item.name === 'Red' || item.name === 'Shopping' || item.name === 'ExitEntry' ||
            item.name === 'ticket') {
            this.getUIContext().getPromptAction().showToast({
              message: $r('app.string.toast')
            })
          } else {
            buildRouterModel(RouterNameConstants.ENTRY_HAP, BuilderNameConstants.homePage + '_' + item.name)
          }
        })
      }, (item: ItemData) => JSON.stringify(item))
    }
    .columnsTemplate('1fr 1fr 1fr 1fr')
    .rowsTemplate('1fr 1fr')
    .columnsGap('8vp')
    .rowsGap('12vp')
    .height('148vp')
    .padding({ top: '12vp', bottom: '12vp' })
    .backgroundColor(Color.White)
  }

  @Builder
  thirdGridBuilder(items: ItemData[]) {
    // 网格
    Grid() {
      ForEach(items, (thirdItem: ItemData) => {
        GridItem() {
          Column() {
            Image(thirdItem.img)
              .width(this.getUIContext().px2vp(158 * 3.5))
              .height(this.getUIContext().px2vp(105 * 3.5))
              .borderRadius(this.getUIContext().px2vp(14 * 3.5))
              .margin({ top: this.getUIContext().px2vp(10 * 3.5) })
            Text(thirdItem.title)
              .fontSize(this.getUIContext().px2vp(14 * 3.5))
              .fontWeight(400)
              .margin({ top: this.getUIContext().px2vp(10 * 3.5) })
          }
          .alignItems(HorizontalAlign.Start)
        }
      }, (secondItem: ItemData) => JSON.stringify(secondItem))
    }
    .width('100%')
    .height(this.getUIContext().px2vp(300 * 3.5))
    .columnsTemplate('1fr 1fr')
    .rowsTemplate('1fr 1fr')
    .columnsGap(11)
    .rowsGap(12)
    .padding({ left: 16, right: 16 })
    .margin({ top: this.getUIContext().px2vp(4 * 3.5) })
  }

  @Builder
  textBuilder(title: ResourceStr, fSize: string = '18fp', fWeight: FontWeight = FontWeight.Medium,
    fColor: string = '#000000') {
    Text(title)
      .fontSize(fSize ? fSize : '18fp')
      .fontWeight(fWeight)
      .width(CommonConstants.FULL_PARENT)
      .margin({ top: 24, left: 15 })
      .fontColor(fColor)
      .fontWeight(FontWeight.Bold)
  }
}

const builderName = BuilderNameConstants.homePage;
if (!RouterModule.getBuilder(builderName)) {
  const builder: WrappedBuilder<[object]> = wrapBuilder(HomePageBuilder);
  RouterModule.registerBuilder(builderName, builder);
}
