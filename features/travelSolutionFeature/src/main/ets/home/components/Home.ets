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

import {
  ACTIVITY_TITLE,
  ActivityTitleModel,
  ADS_LIST,
  HOME_HEAD_IMAGE,
  HOME_HEAD_TEXT,
  MIDDLE_SWIPER_IMAGE,
  SWIPER_IMAGE
} from '../viewmodel/HomeData';
import { Logger } from '../../common/utils/Logger';
import { RouterParamsLatLng } from '../../common/viewmodel/RouterClass';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';
import { LocalList } from '../../common/components/LocalList';
import { StyleConstants } from '../../common/constants/StyleConstants';
import { scanBarcode, scanCore } from '@kit.ScanKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError, emitter } from '@kit.BasicServicesKit';
import { ILocalData } from '../viewmodel/MockData';
import LocalLifeViewModel from '../viewmodel/LocalLifeViewModel';
import geoLocationManager from '@ohos.geoLocationManager';
import { abilityAccessCtrl, bundleManager, common, Permissions } from '@kit.AbilityKit';

@CustomDialog
struct UndergroundCity {
  @Link city: string;
  @State cityArray: string[] =
    ['天津', '北京', '上海', '广州', '呼和浩特', '重庆', '石家庄', '成都',
      '郑州', '南京', '常州', '南昌', '苏州', '长春', '哈尔滨'];
  @State pressedState: boolean[] = [];
  controller: CustomDialogController;

  aboutToAppear(): void {
    this.pressedState = new Array(this.cityArray.length);
    this.pressedState.fill(false);
  }

  build() {
    Column() {
      Row() {
        Text('选择城市')
          .fontWeight(FontWeight.Bold)
          .lineHeight(27)
          .fontSize(20)
        Image($r('app.media.close'))
          .width('40vp')
          .backgroundColor('#0800000D')
          .borderRadius(40)
          .onClick(() => {
            this.controller.close();
          })
      }.width(StyleConstants.FULL_WIDTH)
      .padding({ top: 8, bottom: 8 })
      .justifyContent(FlexAlign.SpaceBetween)

      Grid() {
        ForEach(this.cityArray, (item: string, index: number) => {
          GridItem() {
            Button('' + item, { type: ButtonType.Capsule })
              .width(96)
              .height(36)
              .fontSize(14)
              .fontWeight(500)
              .fontColor(this.pressedState[index] ? Color.White : Color.Black)
              .backgroundColor(this.pressedState[index] ? '#0A59F7' : '#0d000000')
              .onTouch((event) => {
                if (event.type === TouchType.Down) {
                  this.pressedState[index] = true;
                } else if (event.type === TouchType.Up) {
                  this.pressedState[index] = false;
                }
              })
              .onClick(() => {
                this.city = item;
                this.controller.close();
                AppStorage.setOrCreate('firstSelectCity', item);
                emitter.emit('cityChange', {
                  data: {
                    cityName: item
                  }
                });
              })
          }
        }, (item: string) => item)
      }
      .width(StyleConstants.FULL_WIDTH)
      .layoutWeight(1)
      .columnsTemplate('1fr 1fr 1fr')
      .rowsTemplate('1fr 1fr 1fr 1fr 1fr 1fr')
      .columnsGap(8)
      .rowsGap(20)
      .padding({
        left: 16,
        right: 16,
        top: 10,
        bottom: 10
      })
    }
    .backgroundColor('#e6ffffff')
    .padding({ left: 16, right: 16, top: 8 })
    .height(StyleConstants.FULL_HEIGHT)
  }
}

@Component
export struct Home {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @State localLifeList: ILocalData[] = [];
  @State titleIndex: number = 0;
  @State noticeInfo: string = '地铁部分车站已上线自主票务终端，可办...';
  @State city: string = '';
  @State latitude: number = 0;
  @State longitude: number = 0;
  @State localArea: string = '';
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  private fromStart: boolean = true;
  private step: number = 6;
  private loop: number = Number.POSITIVE_INFINITY;
  private scrollerForList: Scroller = new Scroller();
  dialogController: CustomDialogController = new CustomDialogController({
    builder: UndergroundCity({ city: this.city }),
    alignment: DialogAlignment.Bottom,
    width: '100%',
    height: '50%',
    isModal: true,
    offset: { dx: 0, dy: 30 }
  });
  permissions: Array<Permissions> = ['ohos.permission.LOCATION', 'ohos.permission.APPROXIMATELY_LOCATION'];

  aboutToAppear() {
    this.checkPermissions();
  }

  getLocalLifeList() {
    LocalLifeViewModel.getLocalLifeList().then((data) => {
      this.localLifeList = data;
    });
  }

  invokeScan() {
    let options: scanBarcode.ScanOptions = {
      scanTypes: [scanCore.ScanType.ALL],
      enableMultiMode: true,
      enableAlbum: true
    };
    // 启动扫码，拉起扫码界面
    try {
      scanBarcode.startScanForResult(this.getUIContext().getHostContext(), options)
        .then((result: scanBarcode.ScanResult) => {
          // 收到扫码结果后返回
          hilog.info(0x0001, '[Scan CPSample]', 'Promise scan result: %{public}s', JSON.stringify(result));
        })
        .catch((error: BusinessError) => {
          hilog.error(0x0001, '[Scan CPSample]', 'Promise error: %{public}s', JSON.stringify(error));
        });
    } catch (error) {
      hilog.error(0x0001, '[Scan CPSample]', 'failReason: %{public}s', JSON.stringify(error));
    }
  }

  doHeadClick(index: number) {
    if (index !== undefined) {
      this.titleIndex = index;
    }
    if (0 === this.titleIndex) {
      this.pageStack.pushPathByName('MapPage', new RouterParamsLatLng(this.latitude, this.longitude, this.localArea));
    }
    if (1 === this.titleIndex) {
      this.pageStack.pushPathByName('Reservation', null);
    }
  }

  // 校验应用是否被授予定位权限，可以通过调用checkAccessToken()方法来校验当前是否已经授权。
  async checkAccessToken(permission: Permissions): Promise<abilityAccessCtrl.GrantStatus> {
    let atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
    let grantStatus: abilityAccessCtrl.GrantStatus = abilityAccessCtrl.GrantStatus.PERMISSION_DENIED;

    // 获取应用程序的accessTokenID
    let tokenId: number = 0;
    try {
      let bundleInfo: bundleManager.BundleInfo =
        await bundleManager.getBundleInfoForSelf(bundleManager.BundleFlag.GET_BUNDLE_INFO_WITH_APPLICATION);
      let appInfo: bundleManager.ApplicationInfo = bundleInfo.appInfo;
      tokenId = appInfo.accessTokenId;
    } catch (error) {
      const ERR: BusinessError = error as BusinessError;
      Logger.error('err', `failed to get bundle info: ${ERR.code} ${ERR.message}`);
    }

    // 校验应用是否被授予权限
    try {
      grantStatus = await atManager.checkAccessToken(tokenId, permission);
    } catch (error) {
      const ERR: BusinessError = error as BusinessError;
      Logger.error('err', `failed to check access token: ${ERR.code} ${ERR.message}`);
    }
    return grantStatus;
  }

  // 校验应用是否被授予定位权限，可以通过调用checkAccessToken()方法来校验当前是否已经授权。
  async checkPermissions(): Promise<void> {
    let grantStatus: abilityAccessCtrl.GrantStatus = await this.checkAccessToken(this.permissions[0]);
    if (grantStatus === abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED) {
      // 已经授权，可以继续访问目标操作
      this.getLocationInfo();
    } else {
      // 申请麦克风权限
      this.reqPermissionsFromUser(this.permissions, this.getUIContext().getHostContext() as common.UIAbilityContext);
    }
  }

  //如果没有被授予定位权限，动态向用户申请授权
  reqPermissionsFromUser(permissions: Array<Permissions>, context: common.UIAbilityContext): void {
    let atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
    // requestPermissionsFromUser会判断权限的授权状态来决定是否唤起弹窗
    atManager.requestPermissionsFromUser(context, permissions).then((data) => {
      let grantStatus: Array<number> = data.authResults;
      let length: number = grantStatus.length;
      for (let i = 0; i < length; i++) {
        if (grantStatus[i] === 0) {
          // 用户授权，可以继续访问目标操作
          this.getLocationInfo();
        } else {
          // 用户拒绝授权，提示用户必须授权才能访问当前页面的功能，并引导用户到系统设置中打开相应的权限
          return;
        }
      }
      // 授权成功
    }).catch((err: BusinessError) => {
      Logger.error('Home', `request permission error: ${err.code} ${err.message}`);
    });
  }

  getLocationInfo() {
    let requestInfo: geoLocationManager.LocationRequest = {
      'priority': geoLocationManager.LocationRequestPriority.FIRST_FIX,
      'timeInterval': 0,
      'distanceInterval': 0,
      'maxAccuracy': 0
    };
    let locationChange = (location: geoLocationManager.Location): void => {
      //逆地理编码
      try {
        let isAvailable = geoLocationManager.isGeocoderAvailable();
        if (isAvailable) {
          let reverseGeocodeRequest: geoLocationManager.ReverseGeoCodeRequest =
            { 'latitude': location.latitude, 'longitude': location.longitude, 'maxItems': 1 };
          this.latitude = location.latitude;
          this.longitude = location.longitude;
          try {
            geoLocationManager.getAddressesFromLocation(reverseGeocodeRequest, (err, data) => {
              if (err) {
                geoLocationManager.off('locationChange', locationChange);
              } else {
                this.city = (data[0].locality + '') || '';
                AppStorage.setOrCreate('firstSelectCity', data[0].locality + '');
                this.localArea = data[0].placeName + '';
                geoLocationManager.off('locationChange', locationChange);
              }
            });
          } catch (err) {
            geoLocationManager.off('locationChange', locationChange);
          }
        }
      } catch (err) {
        geoLocationManager.off('locationChange', locationChange);
      }
    };
    try {
      geoLocationManager.on('locationChange', requestInfo, locationChange);
      geoLocationManager.getCurrentLocation().then(async (location) => {
        let address = await geoLocationManager.getAddressesFromLocation({
          longitude: location.longitude,
          latitude: location.latitude
        });
        this.city = address[0].locality + '';
      });
    } catch (err) {
      geoLocationManager.off('locationChange');
    }
  }

  @Builder
  SearchTitle() {
    Column() {
      Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
        Row() {
          Text(this.city).fontSize('16vp').fontColor(Color.White)
            .fontWeight(500)

          Image($r('app.media.arrow_down'))
            .height(StyleConstants.FULL_HEIGHT)
            .aspectRatio(1)
        }.flexGrow(1).onClick(() => {
          this.dialogController.open();
        })

        Row() {
          Image($r('app.media.ic_search'))
            .width('16vp')
            .height('16vp')
            .margin({
              left: $r('app.float.vp_twelve'),
              right: $r('app.float.vp_eight')
            })
          TextInput({ placeholder: 'Search' })
            .fontSize(14)
            .layoutWeight(1)
            .height(28)
            .padding({ top: 0, bottom: 0 })
            .backgroundColor(Color.White)
        }
        .height('28vp')
        .width('60%')
        .borderRadius($r('app.float.vp_twenty'))
        .backgroundColor(Color.White)

        Row() {
          Image($r('app.media.ic_message'))
            .width('24vp')
            .height('24vp')
            .aspectRatio(1)
            .margin({ right: '8vp' })
          Image($r('app.media.ic_scan'))
            .width('20vp')
            .height('20vp')
            .aspectRatio(1)
            .onClick(() => {
              this.invokeScan();
            })
        }.flexGrow(1).justifyContent(FlexAlign.End)
      }
      .height('24vp')
      .width(StyleConstants.FULL_WIDTH)
      .margin({ bottom: '8vp' })
    }
    .width(StyleConstants.FULL_WIDTH)
    .padding({ top: $r('app.float.vp_twelve'), bottom: $r('app.float.vp_twelve') })
  }

  @Builder
  classifyTitle() {
    Flex({ justifyContent: FlexAlign.SpaceBetween }) {
      ForEach(HOME_HEAD_TEXT, (item: Resource | string, index: number) => {
        Column() {
          Image(HOME_HEAD_IMAGE[index])
            .width('32vp')
            .height('32vp')
            .margin({ bottom: '4vp' })
          Text(item)
            .fontSize($r('app.float.smaller_font_size'))
            .fontWeight(400)
            .fontColor(Color.White)
        }.onClick(() => {
          this.doHeadClick(index);
        })

      }, (item: Resource) => JSON.stringify(item))
    }
    .margin({ top: $r('app.float.vp_eight') })
    .width(StyleConstants.FULL_WIDTH)
  }

  @Builder
  customSwiper() {
    Swiper() {
      ForEach(SWIPER_IMAGE, (item: Resource) => {
        Image(item)
          .width(StyleConstants.FULL_WIDTH)
          .aspectRatio(StyleConstants.IMAGE_ASPECT_RATIO)
          .borderRadius($r('app.float.vp_sixteen'))
          .backgroundColor(Color.White)
      }, (item: Resource) => JSON.stringify(item))
    }
    .autoPlay(true)
    .itemSpace(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_SM ? 0 : '14vp')
    .width(StyleConstants.FULL_WIDTH)
    .indicator(false)
    .displayCount(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? 3 :
      (this.currentBreakpoint === BreakpointConstants.BREAKPOINT_MD ? 2 :
        1))
    .margin({ bottom: $r('app.float.vp_eight') })
  }

  @Builder
  middleImage() {
    Image($r('app.media.multi_dot'))
      .margin({
        top: '10vp',
        bottom: '10vp'
      })
    Image($r('app.media.bus_subway_app'))
      .margin({ bottom: '10vp' })
  }

  @Builder
  noticeTitle() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Image($r('app.media.notification'))
        .width('16vp')
        .objectFit(ImageFit.Auto)
        .margin({
          right: '4vp'
        })
      Text('地铁公告')
        .fontColor('#0A57F9')
        .fontSize(12)
        .fontWeight(500)
        .lineHeight(16)
        .margin({ right: 5 })
      Image($r('app.media.ic_divider'))
        .width(1)
        .height(12)
      Marquee({
        start: true,
        step: this.step,
        loop: this.loop,
        fromStart: this.fromStart,
        src: this.noticeInfo
      })
        .fontSize(12)
        .onClick(() => {
          this.pageStack.pushPathByName('Notice', null);
        })
        .width('70%')
        .margin({ left: 5, right: 5 })

      Image($r('app.media.ic_route_arrow'))
        .width('10vp')
        .height('10vp')
        .onClick(() => {
          this.pageStack.pushPathByName('Notice', null);
        })
    }.width('100%')
    .margin({ bottom: $r('app.float.vp_eight') })
  }

  @Builder
  middleSwiper() {
    Swiper() {
      ForEach(MIDDLE_SWIPER_IMAGE, (item: Resource) => {
        Image(item)
          .width('140vp')
          .objectFit(ImageFit.Auto)
          .borderRadius($r('app.float.vp_eight'))
          .backgroundColor(Color.White)
      }, (item: Resource) => JSON.stringify(item))
    }
    .indicator(DotIndicator.dot().selectedColor($r('app.color.indicator_select')))
    .autoPlay(true)
    .itemSpace('8vp')
    .width(StyleConstants.FULL_WIDTH)
    .indicator(false)
    .displayCount('auto')
    .margin({ bottom: $r('app.float.vp_eight') })
  }

  @Builder
  middleList() {
    Column() {
      Row() {
        List({ space: 16, initialIndex: 0, scroller: this.scrollerForList }) {
          ForEach(ACTIVITY_TITLE, (item: ActivityTitleModel) => {
            ListItem() {
              Column() {
                Image(item.image)
                  .width('60vp')
                  .height('60vp')
                  .margin({ bottom: '5vp' })
                Text(item.title)
                  .fontSize($r('app.float.smaller_font_size'))
              }
            }
          }, (item: string) => JSON.stringify(item))
        }
        .listDirection(Axis.Horizontal)
        .scrollBar(BarState.Off)
      }.width(StyleConstants.FULL_WIDTH)
    }
    .width(StyleConstants.FULL_WIDTH)
    .margin({ bottom: '10vp' })
  }

  @Builder
  ADS_LIST() {
    Row() {
      ForEach(ADS_LIST, (item: Resource) => {
        Image(item)
          .width('108vp')
          .objectFit(ImageFit.Auto)
          .borderRadius($r('app.float.vp_eight'))
          .backgroundColor(Color.White)
      }, (item: Resource) => JSON.stringify(item))

    }.width(StyleConstants.FULL_WIDTH)
    .justifyContent(FlexAlign.SpaceBetween)
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Top }) {
        Column()
          .width(StyleConstants.FULL_WIDTH)
          .height($r('app.float.image_background_height'))
          .linearGradient({
            direction: GradientDirection.Right, // 渐变方向
            repeating: false, // 渐变颜色是否重复
            colors: [['#0A57F9', 1], ['#0A57F9', 1]]
          })
        Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Start }) {
          this.SearchTitle()
          Scroll() {
            Column() {
              this.classifyTitle()
              this.middleImage()
              this.noticeTitle()
              this.middleSwiper()
              this.middleList()
              this.ADS_LIST()
              Row() {
                Image($r('app.media.ic_ver_bar'))
                  .width(3)
                  .height(16)
                  .margin({ right: 8 })
                  .borderRadius(26)
                Text('本地生活')
                  .fontWeight(500)
              }
              .width(StyleConstants.FULL_WIDTH)
              .justifyContent(FlexAlign.Start)
              .margin({ top: 16, bottom: 6 })

              LocalList()
            }
          }
          .scrollBar(BarState.Off)
        }
        .padding({ left: $r('app.float.vp_sixteen'), right: $r('app.float.vp_sixteen'), top: this.topRectHeight })
      }
      .backgroundColor('#F1F3F5')
    }
    .hideTitleBar(true)
  }
}
