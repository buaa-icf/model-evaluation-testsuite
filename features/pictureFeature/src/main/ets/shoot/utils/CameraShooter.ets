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

import { camera } from '@kit.CameraKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { common } from '@kit.AbilityKit';
import { display } from '@kit.ArkUI';

let previewOutput: camera.PreviewOutput;
let cameraInput: camera.CameraInput;
let photoSession: camera.PhotoSession;
let photoOutPut: camera.PhotoOutput;
let currentContext: Context;
let uri: string;

export async function cameraShooting(cameraPosition: number, surfaceId: string,
  context: Context): Promise<number[]> {
  currentContext = context;
  releaseCamera();
  let cameraManager: camera.CameraManager = camera.getCameraManager(context);
  if (!cameraManager) {
    return [];
  }

  // Obtaining the Camera List
  let cameraArray: camera.CameraDevice[] = cameraManager.getSupportedCameras();
  if (cameraArray.length <= 0) {
    return [];
  }
  cameraInput = cameraManager.createCameraInput(cameraArray[cameraPosition]);
  await cameraInput.open();
  let sceneModes: camera.SceneMode[] = cameraManager.getSupportedSceneModes(cameraArray[cameraPosition]);
  let cameraOutputCap: camera.CameraOutputCapability =
    cameraManager.getSupportedOutputCapability(cameraArray[cameraPosition], camera.SceneMode.NORMAL_PHOTO);
  let isSupportPhotoMode: boolean = sceneModes.indexOf(camera.SceneMode.NORMAL_PHOTO) >= 0;
  if (!isSupportPhotoMode) {
    return [];
  }
  if (!cameraOutputCap) {
    return [];
  }

  let previewProfilesArray: camera.Profile[] = cameraOutputCap.previewProfiles;
  let photoProfilesArray: camera.Profile[] = cameraOutputCap.photoProfiles;
  let previewProfile: undefined | camera.Profile = previewProfilesArray.find((profile: camera.Profile) => {
    let screen = display.getDefaultDisplaySync();
    if (screen.width <= 1080) {
      return profile.size.height === 1080 && profile.size.width === 1440;
    } else if (screen.width <= 1440 && screen.width > 1080) {
      return profile.size.height === 1440 && profile.size.width === 1920;
    }
    return profile.size.height <= screen.width && profile.size.height >= 1080 &&
      (profile.size.width / profile.size.height) < (screen.height / screen.width);
  });
  let photoProfile: undefined | camera.Profile = photoProfilesArray.find((profile: camera.Profile) => {
    if (previewProfile) {
      return profile.size.width <= 4096 && profile.size.width >= 2448;
    }
    return undefined;
  });
  previewOutput = cameraManager.createPreviewOutput(previewProfile, surfaceId);
  if (previewOutput === undefined) {
    return [];
  }
  photoOutPut = cameraManager.createPhotoOutput(photoProfile);
  if (photoOutPut === undefined) {
    return [];
  }
  // Save Picture
  setPhotoOutputCb(photoOutPut);

  photoSession = cameraManager.createSession(camera.SceneMode.NORMAL_PHOTO) as camera.PhotoSession;
  if (photoSession === undefined) {
    return [];
  }
  try {
    photoSession.beginConfig();
    photoSession.addInput(cameraInput);
    photoSession.addOutput(previewOutput);
    photoSession.addOutput(photoOutPut);
    await photoSession.commitConfig();
    await photoSession.start();
  } catch (error) {
    console.error('Error configuring or starting photo session:', error);
    // 回滚已添加的输入和输出
    if (photoSession) {
      try {
        await photoSession.stop();
        await photoSession.release();
      } catch (e) {
        console.error('Error stopping or releasing photo session:', e);
      }
    }
    // 释放已创建的输入和输出
    if (cameraInput) {
      try {
        await cameraInput.close();
      } catch (e) {
        console.error('Error closing camera input:', e);
      }
    }
    if (previewOutput) {
      try {
        await previewOutput.release();
      } catch (e) {
        console.error('Error releasing preview output:', e);
      }
    }
    if (photoOutPut) {
      try {
        await photoOutPut.release();
      } catch (e) {
        console.error('Error releasing photo output:', e);
      }
    }
  }
  // Check whether the device supports the flash.
  let flashStatus: boolean = photoSession.hasFlash();
  if (flashStatus) {
    photoSession.setFlashMode(camera.FlashMode.FLASH_MODE_CLOSE);
  }
  // Determine whether the continuous automatic zoom mode is supported.
  let focusModeStatus: boolean = photoSession.isFocusModeSupported(camera.FocusMode.FOCUS_MODE_CONTINUOUS_AUTO);
  if (focusModeStatus) {
    // Set the continuous auto zoom mode
    photoSession.setFocusMode(camera.FocusMode.FOCUS_MODE_CONTINUOUS_AUTO);
  }
  // Obtains the variable focal length ratio range supported by the camera.
  let zoomRatioRange = photoSession.getZoomRatioRange();
  return zoomRatioRange;
}

export function enableLivePic(isMovingPhoto: boolean): void {
  let isSupported: boolean = photoOutPut.isMovingPhotoSupported();
  if (isSupported) {
    photoOutPut.enableMovingPhoto(isMovingPhoto);
  }
}

export function setPhotoZoom(zoom: number): void {
  photoSession.setZoomRatio(zoom);
}

export function getPhotoZoom(): number {
  return photoSession.getZoomRatio();
}

export function setPhotoSmoothZoom(zoom: number): void {
  photoSession.setSmoothZoom(zoom);
}

export function capture(isFront: boolean): void {
  let settings: camera.PhotoCaptureSetting = {
    quality: camera.QualityLevel.QUALITY_LEVEL_HIGH,
    rotation: camera.ImageRotation.ROTATION_0,
    mirror: isFront
  };
  photoOutPut.capture(settings);
}

export async function setPhotoFlashMode(flashMode: number): Promise<void> {
  photoSession.setFlashMode(flashMode);
}

export async function releaseCamera(): Promise<void> {

  if (photoSession) {
    photoSession.stop();
  }
  if (cameraInput) {
    cameraInput.close();
  }
  if (previewOutput) {
    previewOutput.release();
  }
  if (photoSession) {
    photoSession.release();
  }
  if (photoOutPut) {
    photoOutPut.release();
  }
}

// Sets the callback function after capture
function setPhotoOutputCb(photoOutput: camera.PhotoOutput): void {
  photoOutput.on('photoAssetAvailable',
    async (_err: BusinessError, photoAsset: photoAccessHelper.PhotoAsset): Promise<void> => {
      let accessHelper: photoAccessHelper.PhotoAccessHelper =
        photoAccessHelper.getPhotoAccessHelper(currentContext);
      let assetChangeRequest: photoAccessHelper.MediaAssetChangeRequest =
        new photoAccessHelper.MediaAssetChangeRequest(photoAsset);
      assetChangeRequest.saveCameraPhoto();
      await accessHelper.applyChanges(assetChangeRequest);
      uri = photoAsset.uri;
      AppStorage.setOrCreate('photoUri', await photoAsset.getThumbnail());
    });
}

//Use startAbility Jump to System photo
export function previewPhoto(context: Context): void {
  let photoContext = context as common.UIAbilityContext;
  photoContext.startAbility({
    parameters: { uri: uri },
    action: 'ohos.want.action.viewData',
    bundleName: 'com.huawei.hmos.photos',
    abilityName: 'com.huawei.hmos.photos.MainAbility'
  });
}