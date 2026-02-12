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

import { generateBarcode, scanCore } from '@kit.ScanKit';
import { image } from '@kit.ImageKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

export class CodeModel {
  private _cityName: string = '';
  private _pixelMap: image.PixelMap | undefined = undefined;

  public set pixelMap(value: image.PixelMap | undefined) {
    this._pixelMap = value;
  }

  public get pixelMap(): image.PixelMap | undefined {
    return this._pixelMap;
  }

  constructor(cityName: string = '', pixelMap: image.PixelMap | undefined = undefined) {
    this._cityName = cityName;
    this._pixelMap = pixelMap;
  }

  public set cityName(value: string) {
    this._cityName = value;
  }

  public get cityName(): string {
    return this._cityName;
  }

  getQRCodeTextFromCity(options?: generateBarcode.CreateOptions): Promise<image.PixelMap | undefined> {
    return new Promise((resolve, reject) => {
      if (!this._cityName) {
        this._pixelMap = undefined;
        resolve(undefined);
      }

      if (canIUse('SystemCapability.Multimedia.Scan.GenerateBarcode')) {

        let defaultOptions: generateBarcode.CreateOptions = {
          scanType: scanCore.ScanType.QR_CODE,
          height: 200,
          width: 200
        };

        generateBarcode.createBarcode(this._cityName, options ? options : defaultOptions).then((pixelMap) => {
          this._pixelMap = pixelMap;
          resolve(pixelMap);
        }).catch((error: BusinessError) => {
          hilog.error(0x0001, '[generateBarcode]', 'promise error : %{public}s', JSON.stringify(error));
        });
      } else {
        this._pixelMap = undefined;
        reject(undefined);
      }
    });
  }
}