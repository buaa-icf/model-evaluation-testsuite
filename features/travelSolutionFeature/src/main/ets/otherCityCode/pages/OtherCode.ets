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

import { image } from '@kit.ImageKit';
import { CodeModel } from '../../common/viewmodel/CodeModel';
import { emitter } from '@kit.BasicServicesKit';

interface CityParam {
  cityName: string
}

@Entry
@Component
export struct OtherCode {
  @State pixelMap: image.PixelMap | undefined = undefined;
  @State codeMessage: string = '';
  codeModel = new CodeModel();

  async aboutToAppear() {
    this.codeModel.cityName = this.codeMessage ? this.codeMessage : (AppStorage.get('firstSelectCity') || '南京市');
    this.pixelMap = await this.codeModel.getQRCodeTextFromCity();
    emitter.on('cityChange', async (event) => {
      let data = event.data as CityParam;
      this.codeModel.cityName = data.cityName || '';
      this.pixelMap = await this.codeModel.getQRCodeTextFromCity();
    });
  }

  aboutToDisappear(): void {
    emitter.off('cityChange');
  }

  build() {
    NavDestination() {
      Column() {
        Image(this.pixelMap).width(300).height(300).objectFit(ImageFit.Contain)
      }
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .height('100%')
    }
    .hideTitleBar(true)
  }
}