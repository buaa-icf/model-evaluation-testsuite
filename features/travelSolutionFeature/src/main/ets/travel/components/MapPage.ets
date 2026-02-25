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

import { map, mapCommon, MapComponent } from '@kit.MapKit';
import { AsyncCallback } from '@kit.BasicServicesKit';
import { RouterParamsLatLng } from '../../common/viewmodel/RouterClass';

@Component
export struct HuaweiMap {
  @State private mapOption?: mapCommon.MapOptions = {
    position: {
      target: {
        latitude: 0,
        longitude: 0
      },
      zoom: 15
    }
  };
  @State longitude: number = 0;
  @State latitude: number = 0;
  @State localArea: string = '';
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  @StorageProp('bottomRectHeight') bottomRectHeight: number = 0;
  private callback?: AsyncCallback<map.MapComponentController>;
  private mapController?: map.MapComponentController;
  private marker?: map.Marker;

  aboutToAppear() {
    // 地图初始化的回调
    this.callback = async (err, mapController) => {
      if (!err) {
        // 获取地图的控制器类，用来操作地图
        this.mapController = mapController;
        let markerOptions: mapCommon.MarkerOptions = {
          position: {
            latitude: this.latitude,
            longitude: this.longitude
          },
          rotation: 0,
          visible: true,
          zIndex: 0,
          alpha: 1,
          anchorU: 0.5,
          anchorV: 1,
          clickable: true,
          draggable: true,
          flat: false
        };
        // 创建Marker
        this.marker = await this.mapController.addMarker(markerOptions);
        this.mapController.on('mapLoad', () => {
        });
      }
    };
  }

  @Builder
  Title() {
    Column() {
      Flex({ direction: FlexDirection.Row }) {
        Image($r('app.media.ic_back'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
          .onClick(() => {
            this.pageStack.pop();
          })

        Flex({ justifyContent: FlexAlign.Center }) {
          Text('路线查询')
            .fontSize(25)
        }
        .height('50')

        Image($r('app.media.icon_more_dark_theme'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
      }
      .height('24vp')
      .width('100%')
      .margin({ bottom: '18vp' })
    }
    .width('100%')
    .padding({ top: '12vp', left: '8' })
  }

  @Builder
  Search() {
    Flex({ justifyContent: FlexAlign.SpaceAround }) {
      Row() {
        Image($r('app.media.ic_search'))
          .width('16vp')
          .height('16vp')
          .margin({
            left: $r('app.float.vp_twelve'),
            right: $r('app.float.vp_eight')
          })
      }
      .height('24vp')
      .width('50%')
      .borderRadius($r('app.float.vp_twenty'))
      .backgroundColor(Color.White)
      .onClick(() => {
        this.pageStack.pushPathByName('RouterPlan',
          new RouterParamsLatLng(this.latitude, this.longitude, this.localArea))
      });
    }
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        this.Search()
        Stack() {
          // 调用MapComponent组件初始化地图
          MapComponent({ mapOptions: this.mapOption, mapCallback: this.callback })
        }
        .padding('12vp')
        .layoutWeight(1)
      }.height('100%')
      .padding({ top: this.topRectHeight, bottom: this.bottomRectHeight })
    }.hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      this.latitude = (ctx?.pathInfo?.param as RouterParamsLatLng).latitude;
      this.longitude = (ctx?.pathInfo?.param as RouterParamsLatLng).longitude;
      this.localArea = (ctx?.pathInfo?.param as RouterParamsLatLng).localArea;
      this.mapOption = {
        position: {
          target: {
            latitude: this.latitude,
            longitude: this.longitude
          },
          zoom: 15
        }
      };
    })
  }
}