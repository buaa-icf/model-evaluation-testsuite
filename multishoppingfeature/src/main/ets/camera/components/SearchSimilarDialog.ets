/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License,Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';
import { Commodity } from '../../common/viewmodel/CommodityModel';
import { CommodityList } from '../../common/components/CommodityList';
import { LocalDataManager } from '../../common/utils/LocalDataManager';
import { StyleConstants } from '../../common/constants/StyleConstants';
import { image } from '@kit.ImageKit';

@CustomDialog
export struct SearchSimilarDialog {
  @StorageLink('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_LG;
  @State uri: image.PixelMap | Resource | string | undefined = undefined;
  @Prop codeValue: string = '';
  @State commodityList: Commodity[] = [];
  private localDataManger: LocalDataManager = LocalDataManager.instance();
  callback = () => {
  };
  controller?: CustomDialogController;

  aboutToAppear() {
    this.commodityList = this.localDataManger.queryCommodityList();
    if (!this.uri && !this.codeValue) {
      this.uri = AppStorage.get<PixelMap>('imageMap');
    }
  }

  build() {
    Column() {
      Row() {
        Image($rawfile('ic_close.png'))
          .height(20)
          .width(20);
      }
      .alignSelf(ItemAlign.End)
      .margin({ top: 60, bottom: 10, right: 20 })
      .onClick(() => {
        this.controller?.close();
        this.callback();
      });

      Column() {
        if (this.codeValue) {
          Column() {
            Text('扫描结果');
            Text(this.codeValue !== '-1' ? `码值：${this.codeValue}` : '没有发现条码/二维码，为您推荐同款商品');
          }
          .margin({ left: 20, bottom: 20 })
          .alignSelf(ItemAlign.Start)
          .alignItems(HorizontalAlign.Start);

        }
        if (this.uri) {
          Image(this.uri)
          // AIImage({imageSrc: this.uri})
            .margin({ left: 20, bottom: 20 })
            .width(60)
            .height(60);
        }
        Text('找同款')
          .margin({ left: 20, bottom: 20 });

      }
      .alignSelf(ItemAlign.Start)
      .alignItems(HorizontalAlign.Start);

      Divider();

      CommodityList({
        commodityList: $commodityList,
        column: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? StyleConstants.DISPLAY_FOUR :
          (this.currentBreakpoint === BreakpointConstants.BREAKPOINT_MD ?
            StyleConstants.DISPLAY_THREE : StyleConstants.DISPLAY_TWO)
      });

    }
    .border({
      radius: {
        topRight: 10,
        topLeft: 10
      }
    })
    .backgroundColor(Color.White)
    .width('100%');
  }
}