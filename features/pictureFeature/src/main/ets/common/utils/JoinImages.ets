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
import { hilog } from '@kit.PerformanceAnalysisKit';
import { ImageUtils } from './ImageUtils';

/**
 * 对图片进行拼接
 * @param images 图片地址
 * @param isH 是否横向拼接，默认横向
 * @returns
 */
export async function joinImages(images: Array<string> | Array<image.PixelMap>, isH = true) {
  try {
    if (images.length < 2) {
      return null;
    }
    let buffer1: ArrayBuffer;
    let buffer2: ArrayBuffer;
    let pixelMap1 = ImageUtils.clonePixelMap(images[0] as PixelMap);
    let pixelMap2 = ImageUtils.clonePixelMap(images[1] as PixelMap);
    buffer1 = new ArrayBuffer(pixelMap1.getPixelBytesNumber());
    buffer2 = new ArrayBuffer(pixelMap2.getPixelBytesNumber());
    pixelMap1.readPixelsToBufferSync(buffer1);
    pixelMap2.readPixelsToBufferSync(buffer2);

    // 创建imageSource
    const imageSource1 = image.createImageSource(buffer1);
    const imageSource2 = image.createImageSource(buffer2);
    const imageInfo1 = pixelMap1.getImageInfoSync();
    const imageInfo2 = pixelMap2.getImageInfoSync();
    const singleWidth1 = imageInfo1.size.width;
    const singleHeight1 = imageInfo1.size.height;
    const singleWidth2 = imageInfo2.size.width;
    const singleHeight2 = imageInfo2.size.height;

    const combineOpts: image.InitializationOptions = {
      alphaType: 0,
      editable: true,
      srcPixelFormat: image.PixelMapFormat.RGBA_8888,
      pixelFormat: image.PixelMapFormat.RGBA_8888,
      size: isH ? { width: singleWidth1 + singleWidth2, height: Math.max(singleHeight1, singleHeight2) } :
        { width: Math.max(singleWidth1, singleWidth2), height: singleHeight1 + singleHeight2 }
    };
    const singleOpts1: image.DecodingOptions = {
      editable: true,
      desiredSize: { width: singleWidth1, height: singleHeight1 }
    };
    const singleOpts2: image.DecodingOptions = {
      editable: true,
      desiredSize: { width: singleWidth2, height: singleHeight2 }
    };
    const combineColor = new ArrayBuffer(combineOpts.size.width * combineOpts.size.height * 4);
    const newPixelMap = image.createPixelMapSync(combineColor, combineOpts);
    for (let x = 0; x < images.length; x++) {
      const singleOpts = x === 0 ? singleOpts1 : singleOpts2;
      let singleColor = new ArrayBuffer(singleOpts.desiredSize!.width * singleOpts.desiredSize!.height * 4);
      let imageSource = x === 0 ? imageSource1 : imageSource2;
      let singleWidth = x === 0 ? singleWidth1 : singleWidth2;
      let singleHeight = x === 0 ? singleHeight1 : singleHeight2;
      // 读取小图
      const singlePixelMap = x === 0 ? pixelMap1 : pixelMap2;
      singlePixelMap.readPixelsSync({
        pixels: singleColor,
        offset: 0,
        stride: singleWidth * 4,
        region: {
          size: { height: singleHeight, width: singleWidth },
          x: 0,
          y: 0
        }
      });
      // 写入大图
      let area: image.PositionArea = {
        pixels: singleColor,
        offset: 0,
        stride: singleWidth * 4,
        region: {
          size: { height: singleHeight, width: singleWidth },
          x: isH ? x === 0 ? 0 : singleWidth1 : 0,
          y: isH ? 0 : x === 0 ? 0 : singleHeight1
        }
      };
      await newPixelMap.writePixels(area);
    }

    return newPixelMap;
  } catch (err) {
    hilog.error(0x0000, 'JOIN_IMAGES', 'PictureJoinTogether join error: ' + JSON.stringify(err));
  }
  return null;
}