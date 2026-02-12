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

import { abilityAccessCtrl, common, Permissions } from '@kit.AbilityKit';
import { camera } from '@kit.CameraKit';
import { CameraConstants } from '../constants/CameraConstants';
import { filePreview } from '@kit.PreviewKit';
import {
  cameraShooting,
  capture,
  enableLivePic,
  getPhotoZoom,
  previewPhoto,
  setPhotoFlashMode,
  setPhotoSmoothZoom,
  setPhotoZoom
} from '../utils/CameraShooter';
import display from '@ohos.display';
import { curves } from '@kit.ArkUI';
import { sensor } from '@kit.SensorServiceKit';
import PermissionsRequest from '../utils/PermissionsRequest';

let cameraPosition = 0;
let surfaceId = '';
let zoomRatioRange: number[] = [];
let currentFov: number = 1;

@Builder
export function ShootPageBuilder(name: string, param: Object) {
  ShootPage();
}

@Component
export struct ShootPage {
  mXComponentController: XComponentController = new XComponentController;
  cameraPermission: Array<Permissions> = ['ohos.permission.CAMERA'];
  microphonePermission: Array<Permissions> = ['ohos.permission.MICROPHONE'];
  uiAbilityContext: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
  context = this.getUIContext().getHostContext() as Context;
  @State isPhoto: boolean = true;
  @State isFront: boolean = false;
  // Is recording now
  @State recording: boolean = false;
  @StorageLink('photoUri') photoUri: string | Resource | PixelMap = '';
  // Indicates whether the current preview type is an image
  @State currentPic: boolean = true;
  @LocalStorageLink('flashPic') flashPic: Resource = $r('app.media.ic_camera_public_flash_off');
  @LocalStorageLink('zoom') zoom: number = 1;
  @LocalStorageLink('isStabilization') isStabilization: boolean = false;
  @LocalStorageLink('isMovingPhoto') isMovingPhoto: boolean = false;
  textTimerController: TextTimerController = new TextTimerController();
  @State rotation: number = 0;
  @State isShowZoom: boolean = false;
  @Consume('pageRouter') pageRouter: NavPathStack;
  private aiController: ImageAnalyzerController = new ImageAnalyzerController();

  onPageShow(): void {
    filePreview.closePreview(this.context);
  }

  aboutToAppear() {
    sensor.on(sensor.SensorId.GRAVITY, (data: sensor.GravityResponse) => {
      let degree: number = -1;
      degree = this.getCalDegree(data.x, data.y, data.z);
      if (degree >= 0 && (degree <= 30 || degree >= 330)) {
        this.rotation = camera.ImageRotation.ROTATION_0;
      } else if (degree >= 60 && degree <= 120) {
        // Use ROTATION_90 when degree range is [60, 120]
        this.rotation = camera.ImageRotation.ROTATION_270;
      } else if (degree >= 150 && degree <= 210) {
        // Use ROTATION_180 when degree range is [150, 210]
        this.rotation = camera.ImageRotation.ROTATION_180;
      } else if (degree >= 240 && degree <= 300) {
        // Use ROTATION_270 when degree range is [240, 300]
        this.rotation = camera.ImageRotation.ROTATION_90;
      }
    });
    abilityAccessCtrl.createAtManager().requestPermissionsFromUser(this.context, this.cameraPermission);
  }

  aboutToDisappear(): void {
    sensor.off(sensor.SensorId.GRAVITY);
  }

  getCalDegree(x: number, y: number, z: number): number {
    let degree: number = -1;
    // three is Effective Delta Angle Threshold Coefficient
    if ((x * x + y * y) * 3 < z * z) {
      return degree;
    }
    degree = 90 - (Number)(Math.round(Math.atan2(y, -x) / Math.PI * 180));
    return degree >= 0 ? degree % 360 : degree % 360 + 360;
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image(this.isMovingPhoto ? $r('app.media.live_photo_on') : $r('app.media.live_photo_off'))
            .height(CameraConstants.IMAGE_SIZE)
            .margin(CameraConstants.MARGIN)
            .visibility(this.isPhoto && !this.isFront ? Visibility.Visible : Visibility.Hidden)
            .onClick(() => {
              abilityAccessCtrl.createAtManager().requestPermissionsFromUser(this.context,
                this.microphonePermission).then(() => {
                this.isMovingPhoto = !this.isMovingPhoto;
                enableLivePic(this.isMovingPhoto);
              }
              );
            });
          Image(this.flashPic)
            .height(CameraConstants.IMAGE_HEIGHT)
            .margin(CameraConstants.MARGIN)
            .visibility(this.isFront ? Visibility.Hidden : Visibility.Visible)
            .bindMenu([
              {
                value: 'off',
                action: async (): Promise<void> => {
                  let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                  // 权限申请成功后，进行对应业务处理
                  let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                  if (permissionAllowed) {
                    this.flashPic = $r('app.media.ic_camera_public_flash_off');
                    this.switchFlash(camera.FlashMode.FLASH_MODE_CLOSE);
                  } else {
                    await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                  }
                }
              },
              {
                value: 'on',
                action: async (): Promise<void> => {
                  let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                  // 权限申请成功后，进行对应业务处理
                  let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                  if (permissionAllowed) {
                    this.flashPic = $r('app.media.ic_camera_public_flash_on');
                    this.switchFlash(camera.FlashMode.FLASH_MODE_OPEN);
                  } else {
                    await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                  }
                }
              },
              {
                value: 'auto',
                action: async (): Promise<void> => {
                  let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                  // 权限申请成功后，进行对应业务处理
                  let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                  if (permissionAllowed) {
                    this.flashPic = $r('app.media.ic_camera_public_flash_auto');
                    this.switchFlash(camera.FlashMode.FLASH_MODE_AUTO);
                  } else {
                    await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                  }
                }
              },
              {
                value: 'always_on',
                action: async (): Promise<void> => {
                  let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                  // 权限申请成功后，进行对应业务处理
                  let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                  if (permissionAllowed) {
                    this.flashPic = $r('app.media.ic_camera_public_flash_always_on');
                    this.switchFlash(camera.FlashMode.FLASH_MODE_ALWAYS_OPEN);
                  } else {
                    await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                  }
                }
              },
            ]
            );
        }
        .visibility(this.recording ? Visibility.Hidden : Visibility.Visible)
        .width(CameraConstants.FULL_SCREEN)
        .margin({ top: CameraConstants.MARGIN_TOP, bottom: CameraConstants.MARGIN_HEIGHT })
        .justifyContent(FlexAlign.SpaceAround);

        Stack() {
          XComponent({
            type: XComponentType.SURFACE,
            controller: this.mXComponentController,
            imageAIOptions: {
              types: [ImageAnalyzerType.SUBJECT],
              aiController: this.aiController
            }
          })
            .gesture(
              PinchGesture({ fingers: 2 })
                .onActionUpdate((event: GestureEvent) => {
                  if (event && !this.isStabilization) {
                    this.zoom = currentFov * event.scale;
                    this.isShowZoom = true;
                    if (this.zoom > (zoomRatioRange[1])) {
                      this.zoom = zoomRatioRange[1];
                    } else if (this.zoom < zoomRatioRange[0]) {
                      this.zoom = zoomRatioRange[0];
                    }
                    setPhotoZoom(this.zoom);
                  }
                })
                .onActionEnd(() => {
                  currentFov = getPhotoZoom();
                  this.isShowZoom = false;
                })
            )
            .onLoad(async () => {
              this.mXComponentController.setXComponentSurfaceRect({
                surfaceWidth: display.getDefaultDisplaySync().width,
                surfaceHeight: 1600
              });
              surfaceId = this.mXComponentController.getXComponentSurfaceId();
            })
            .height(CameraConstants.SURFACE_HEIGHT);
          Row() {
            Image(0 < this.zoom && this.zoom < 1 ? $r('app.media.W_0') : $r('app.media.W'))
              .height(CameraConstants.ZOOM_SIZE)
              .onClick(async () => {
                let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                // 权限申请成功后，进行对应业务处理
                let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                if (permissionAllowed) {
                  this.zoom = zoomRatioRange[0];
                  currentFov = this.zoom;
                  setPhotoZoom(this.zoom);
                } else {
                  await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                }
              });
            Image($r('app.media.small_2x'))
              .height(CameraConstants.SMALL_DOT)
              .opacity(CameraConstants.OPACITY)
              .margin({ left: CameraConstants.MARGIN_LEFT });
            Image(1 <= this.zoom && this.zoom < 5 ? $r('app.media.1x_0') : $r('app.media.1x'))
              .margin({ left: CameraConstants.MARGIN_LEFT })
              .height(CameraConstants.ZOOM_SIZE)
              .onClick(async () => {
                let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                // 权限申请成功后，进行对应业务处理
                let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                if (permissionAllowed) {
                  this.zoom = 1;
                  this.setZoom();
                } else {
                  await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                }
              });
            Image($r('app.media.small_2x'))
              .margin({ left: CameraConstants.MARGIN_LEFT })
              .height(CameraConstants.SMALL_DOT)
              .opacity(CameraConstants.OPACITY);
            Image(5 <= this.zoom && this.zoom < 10 ? $r('app.media.5x_0') : $r('app.media.5x'))
              .margin({ left: CameraConstants.MARGIN_LEFT })
              .height(CameraConstants.ZOOM_SIZE)
              .onClick(async () => {
                let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                // 权限申请成功后，进行对应业务处理
                let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                if (permissionAllowed) {
                  this.zoom = 5;
                  this.setZoom();
                } else {
                  await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                }
              });
            Image($r('app.media.small_2x'))
              .margin({ left: CameraConstants.MARGIN_LEFT })
              .height(CameraConstants.SMALL_DOT)
              .opacity(CameraConstants.OPACITY);
            Image(this.zoom >= 10 ? $r('app.media.10x_0') : $r('app.media.10x'))
              .margin({ left: CameraConstants.MARGIN_LEFT })
              .height(CameraConstants.ZOOM_SIZE)
              .onClick(async () => {
                let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                // 权限申请成功后，进行对应业务处理
                let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                if (permissionAllowed) {
                  this.zoom = 10;
                  this.setZoom();
                } else {
                  await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                }
              });
          }
          .visibility(this.isFront || this.isStabilization ? Visibility.Hidden : Visibility.Visible)
          .margin({ top: 400 });

          Text(this.zoom === zoomRatioRange[0] ? 'wide angle' : this.zoom.toFixed(1) + 'x')
            .fontColor(Color.White)
            .margin({ top: 250 })
            .visibility(this.isShowZoom && !this.isFront ? Visibility.Visible : Visibility.Hidden);
        };

        Row() {
          Text('拍照')
            .fontColor(Color.White);
        }
        .visibility(this.recording ? Visibility.Hidden : Visibility.Visible)
        .justifyContent(FlexAlign.SpaceAround)
        .width(CameraConstants.CENTER_WIDTH)
        .height(CameraConstants.CAPTURE_SIZE)
        .margin({ bottom: CameraConstants.MARGIN_HEIGHT });

        Row() {
          Image(this.photoUri)
            .borderWidth(this.photoUri === '' ? 0 : 1)
            .visibility(this.recording ? Visibility.Hidden : Visibility.Visible)
            .borderColor(Color.White)
            .height(CameraConstants.CAMERA_SWITCH_SIZE)
            .width(CameraConstants.CAMERA_SWITCH_SIZE)
            .borderRadius(CameraConstants.CAMERA_SWITCH_SIZE / 2)
            .rotate({ angle: this.rotation })
            .animation({ curve: curves.springMotion() })
            .onClick(() => {
              if (this.photoUri !== '') {
                previewPhoto(this.context);
              }
            });
          Stack() {
            Image($r('app.media.capture'))
              .height(CameraConstants.CAPTURE_SIZE)
              .visibility(this.isPhoto ? Visibility.Visible : Visibility.Hidden)
              .onClick(async () => {
                let permissions: Array<Permissions> = ['ohos.permission.CAMERA'];
                // 权限申请成功后，进行对应业务处理
                let permissionAllowed = await PermissionsRequest.checkPermissions(permissions);
                if (permissionAllowed) {
                  capture(this.isFront);
                  this.currentPic = true;
                } else {
                  await PermissionsRequest.requestPermissionsOnSetting(permissions, this.uiAbilityContext);
                }
              });
          };

          Image($r('app.media.switch_camera'))
            .height(CameraConstants.CAMERA_SWITCH_SIZE)
            .visibility(this.recording ? Visibility.Hidden : Visibility.Visible)
            .onClick(async () => {
              cameraPosition = cameraPosition === 1 ? 0 : 1;
              cameraShooting(cameraPosition, surfaceId, this.context);
              this.Initialize();
              this.isFront = cameraPosition !== 0;
            });
        }
        .width(CameraConstants.FULL_SCREEN)
        .justifyContent(FlexAlign.SpaceAround);
      }
      .height(CameraConstants.FULL_SCREEN)
      .backgroundColor(Color.Black);
    }
    .hideTitleBar(true)
    .onShown(async () => {
      zoomRatioRange = await cameraShooting(cameraPosition, surfaceId, this.context);

    });
  }

  Initialize(): void {
    this.zoom = 1;
    currentFov = 1;
    this.isStabilization = false;
    this.flashPic = $r('app.media.ic_camera_public_flash_off');
    this.isMovingPhoto = false;
  }

  switchFlash(flashMode: number): void {
    setPhotoFlashMode(flashMode);
  }

  setZoom(): void {
    currentFov = this.zoom;
    setPhotoSmoothZoom(this.zoom);
  }
}
