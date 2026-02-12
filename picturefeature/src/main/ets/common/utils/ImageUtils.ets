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
import { dataSharePredicates } from '@kit.ArkData';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { fileIo } from '@kit.CoreFileKit';
import { image } from '@kit.ImageKit';
import Logger from './Logger';


class MediaDataHandler implements photoAccessHelper.MediaAssetDataHandler<ArrayBuffer> {
  onDataPrepared(data: ArrayBuffer) {
    if (data === undefined) {
      Logger.error('Error occurred when preparing data');
      return;
    }
    Logger.info('on image data prepared');
    // 应用自定义对资源数据的处理逻辑
  }
}

export class ImageUtils {
  static context:Context
  async getResourceByUri() {
    let predicates: dataSharePredicates.DataSharePredicates = new dataSharePredicates.DataSharePredicates();
    let uri = 'file://media/Photo/1/IMG_datetime_0001/displayName.jpg' // 需保证此uri已存在。
    predicates.equalTo(photoAccessHelper.PhotoKeys.URI, uri.toString());
    let fetchOptions: photoAccessHelper.FetchOptions = {
      fetchColumns: [photoAccessHelper.PhotoKeys.TITLE],
      predicates: predicates
    };

    try {
      let phAccessHelper = photoAccessHelper.getPhotoAccessHelper(ImageUtils.context);
      let fetchResult: photoAccessHelper.FetchResult<photoAccessHelper.PhotoAsset> =
        await phAccessHelper.getAssets(fetchOptions);
      let photoAsset: photoAccessHelper.PhotoAsset = await fetchResult.getFirstObject();
      Logger.info('getAssets photoAsset.uri : ' + photoAsset.uri);
      // 获取属性值，以标题为例；对于非默认查询的属性，get前需要在fetchColumns中添加对应列名
      Logger.info('title : ' + photoAsset.get(photoAccessHelper.PhotoKeys.TITLE));
      // 请求图片资源数据
      let requestOptions: photoAccessHelper.RequestOptions = {
        deliveryMode: photoAccessHelper.DeliveryMode.HIGH_QUALITY_MODE,
      }
      await photoAccessHelper.MediaAssetManager.requestImageData(ImageUtils.context, photoAsset, requestOptions,
        new MediaDataHandler());
      Logger.info('requestImageData successfully');
      fetchResult.close();
    } catch (err) {
      Logger.error('getAssets failed with err: ' + err);
    }
  }

  static getBufferByUri(uri: string): ArrayBuffer {
    let file = fileIo.openSync(uri)
    let length = fileIo.statSync(file.fd).size
    let buffer = new ArrayBuffer(length)
    fileIo.readSync(file.fd, buffer)
    return buffer
  }

  /**
   *  复制（深拷贝）一个新的PixelMap
   *
   * @param pixelMap - 被复制的PixelMap。
   * @param desiredPixelFormat - 新PixelMap的像素格式。如果不指定，则仍使用原PixelMap的像素格式。
   * @returns 新PixelMap。
   **/
  public static clonePixelMap(pixelMap: PixelMap, desiredPixelFormat?: image.PixelMapFormat): PixelMap {
    // 获取当前PixelMap的图片信息。
    const imageInfo = pixelMap.getImageInfoSync();
    // 读取当前PixelMap的图像像素数据，并按照当前PixelMap的像素格式写入缓冲区数组。
    const buffer = new ArrayBuffer(pixelMap.getPixelBytesNumber());
    pixelMap.readPixelsToBufferSync(buffer);
    // 根据当前PixelMap的图片信息，生成初始化选项。
    const options: image.InitializationOptions = {
      // 当前PixelMap的像素格式。
      srcPixelFormat: imageInfo.pixelFormat,
      // 新PixelMap的像素格式。
      pixelFormat: desiredPixelFormat ?? imageInfo.pixelFormat,
      // 当前PixelMap的尺寸大小。
      size: imageInfo.size
    };
    // 根据初始化选项和缓冲区数组，生成新PixelMap。
    return image.createPixelMapSync(buffer, options);
  }
}