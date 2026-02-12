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

import { map, mapCommon, MapComponent, navi, site } from '@kit.MapKit';
import { RouterParamsLatLng } from '../../common/viewmodel/RouterClass';
import { StyleConstants } from '../../common/constants/StyleConstants';
import { AsyncCallback } from '@kit.BasicServicesKit';

class RouteObj {
  distance: number | undefined = 0;
  distanceDescription: string | undefined = '';
  duration: number | undefined = 0;
  durationDescription: string | undefined = '';
  durationInTraffic: number | undefined = 0;
  durationInTrafficDescription: string | undefined = '';
}

@Component
export struct RouterPlan {
  @Consume('pageStack') pageStack: NavPathStack;
  @State start: string = '';
  @State end: string = '';
  @State activeRouteIndex: number = 0;
  @State activeRouterClassIndex: number = 0;
  @State routes: RouteObj[] = [];
  @State points: Array<mapCommon.LatLng> = [];
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  private mapController?: map.MapComponentController;
  private mapOption?: mapCommon.MapOptions;
  private callback?: AsyncCallback<map.MapComponentController>;
  private routerClass: string[] = ['驾车', '骑行', '步行', '打车', '公交地铁'];
  private startMarker?: map.Marker;
  private endMarker?: map.Marker;
  private mapPolyline?: map.MapPolyline;
  getRoutesLoading: boolean = false;
  scroller: Scroller = new Scroller();
  polylineOption: mapCommon.MapPolylineOptions = {
    points: [],
    clickable: true,
    startCap: mapCommon.CapStyle.BUTT,
    endCap: mapCommon.CapStyle.BUTT,
    geodesic: false,
    jointType: mapCommon.JointType.BEVEL,
    visible: true,
    color: 0xff00ffff,
    width: 15,
    zIndex: 10,
    gradient: false
  };
  markerOptions: mapCommon.MarkerOptions = {
    position: {
      latitude: 2.922865,
      longitude: 101.58584
    },
    rotation: 0,
    visible: true,
    zIndex: 0,
    alpha: 1,
    anchorU: 0.5,
    anchorV: 1,
    clickable: true,
    draggable: false,
    flat: false
  };
  drivingRouteParams: navi.DrivingRouteParams = {
    origins: [{
      'latitude': 31.982129213545843,
      'longitude': 120.27745557768591
    }],
    destination: {
      'latitude': 31.982129213545843,
      'longitude': 120.27745557768591
    },
    waypoints: [],
    language: 'zh_CN'
  };
  routeParams: navi.RouteParams = {
    origins: [],
    destination: { latitude: 54.216608, longitude: -4.66529 },
    language: 'zh_CN',
    avoids: [0, 8],
    extension: 0
  };

  aboutToAppear(): void {
    this.mapOption = {
      position: {
        target: {
          latitude: 39.9,
          longitude: 116.4
        },
        zoom: 10
      }
    };

    // 地图初始化的回调
    this.callback = async (err, mapController) => {
      if (!err) {
        // 获取地图的控制器类，用来操作地图
        this.mapController = mapController;
        this.mapController.on('mapLoad', async () => {
          this.startMarker = await this.mapController?.addMarker(this.markerOptions);
        });
      }
    };
  }

  async getRoutes() {
    if (!this.startMarker || !this.endMarker) {
      return;
    }
    try {
      this.routes = [];
      this.points = [];
      let result: navi.RouteResult;
      const startLatLng = this.startMarker.getPosition();
      const endLatLng = this.endMarker.getPosition();
      if (this.activeRouterClassIndex === 0) {
        this.drivingRouteParams.origins = startLatLng ? [startLatLng] : [];
        this.drivingRouteParams.destination = endLatLng ? endLatLng : { latitude: 39.9, longitude: 116.4 };
        result = await navi.getDrivingRoutes(this.drivingRouteParams);
      } else {
        this.routeParams.origins = startLatLng ? [startLatLng] : [];
        this.routeParams.destination = endLatLng ? endLatLng : { latitude: 39.9, longitude: 116.4 };
        result = this.activeRouterClassIndex === 1 ? await navi.getCyclingRoutes(this.routeParams) :
          await navi.getWalkingRoutes(this.routeParams);
      }
      result.routes[0].steps.forEach(async (step) => {
        this.routes.push({
          distance: step.distance,
          distanceDescription: step.distanceDescription,
          duration: step.duration,
          durationDescription: step.durationDescription,
          durationInTraffic: step.durationInTraffic,
          durationInTrafficDescription: step.durationInTrafficDescription,
        });
        step.roads.forEach((road) => {
          road.polyline.forEach((polyline) => {
            this.points.push(polyline);
          });
        });
      });
      const POINTS = result.routes[0].overviewPolyline == null ? this.points : result.routes[0].overviewPolyline;
      this.polylineOption.points = POINTS.filter((item, index) => index % 2 === 0 || index === POINTS.length - 1);
      if (this.mapPolyline) {
        this.mapPolyline.setPoints(this.polylineOption.points);
      } else {
        this.mapPolyline = await this.mapController?.addPolyline(this.polylineOption);
      }
      this.getRoutesLoading = false;
    } catch (err) {
    }
  }

  @Builder
  ListBuilder() {
    List({ scroller: this.scroller }) {
      ForEach(this.routes, (item: RouteObj, index: number) => {
        ListItem() {
          this.RouterListItem(item, index)
        }
      })
    }
    .scrollBar(BarState.Off)
    .divider({ strokeWidth: 1, color: '#f5f5f5' })
    .width(StyleConstants.FULL_WIDTH)
    .backgroundColor(Color.White)
    .constraintSize({ maxHeight: 200 })
    .position({ bottom: 0 })
    .margin({ top: 5 })
  }

  @Builder
  RouterListItem(route: RouteObj, index: number) {
    Flex({
      direction: FlexDirection.Row,
      justifyContent: FlexAlign.SpaceBetween,
      alignItems: ItemAlign.Center
    }) {
      Column() {
        Text(`路线 ${index + 1}`)
          .fontSize(16)
          .fontColor(this.activeRouteIndex === index ? Color.Blue : '333333')
          .fontWeight(FontWeight.Bold)
          .lineHeight(20)
        Text(`${route.distanceDescription}`)
          .fontSize(14)
          .fontColor(this.activeRouteIndex === index ? Color.Blue : '333333')
          .lineHeight(18)
      }.alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Start)

      Text(`${route.durationInTrafficDescription}`)
        .fontSize(20)
        .fontColor(this.activeRouteIndex === index ? Color.Blue : '333333')
        .fontWeight(FontWeight.Bold)
    }
    .padding($r('app.float.vp_fourteen'))
    .width(StyleConstants.FULL_WIDTH)
    .onClick(() => {
      this.activeRouteIndex = index;
    })
  }

  @Builder
  searchTitle() {
    Flex() {
      Image($r('app.media.ic_back'))
        .aspectRatio(1)
        .width(30)
        .height(30)
        .margin({ right: 10 })
        .onClick(() => {
          this.pageStack.pop();
        })
      Column() {
        Flex({ justifyContent: FlexAlign.Center }) {
          Image($r('app.media.start'))
            .width('30vp')
          TextInput({ text: this.start, placeholder: '起点' })
            .showUnderline(true)
            .onChange((value: string) => {
              this.start = value;
            })
            .onBlur(async () => {
              try {
                const rsp = await site.searchByText({
                  query: this.start,
                  radius: 50,
                  pageIndex: 1,
                  pageSize: 5
                });
                if (rsp && rsp.sites) {
                  let position: mapCommon.LatLng = {
                    latitude: rsp.sites[0]?.location?.latitude || 0,
                    longitude: rsp.sites[0]?.location?.longitude || 0
                  };
                  if (this.startMarker) {
                    this.startMarker?.setPosition(position);
                  } else {
                    this.markerOptions.position = position;
                    this.startMarker = await this.mapController?.addMarker(this.markerOptions);
                  }
                }
              } catch (error) {
              }
            })
          Image($r('app.media.change_direction'))
            .width('50vp')
            .onClick(() => {
              let mid = this.start;
              this.start = this.end;
              this.end = mid;
              let midMarker = this.startMarker;
              this.startMarker = this.endMarker;
              this.endMarker = midMarker;
            })
            .padding(10)
        }
        .height('60vp')

        Flex({ justifyContent: FlexAlign.Center }) {
          Image($r('app.media.end'))
            .width('30vp')
          TextInput({ text: this.end, placeholder: '终点' })
            .showUnderline(true)
            .onChange(async (value: string) => {
              this.end = value;
            })
            .onBlur(async () => {
              try {
                const rsp = await site.searchByText({
                  query: this.end,
                  radius: 50,
                  pageIndex: 1,
                  pageSize: 5,
                  cityId: '025'
                });
                if (rsp !== undefined && rsp.sites !== undefined) {
                  let position: mapCommon.LatLng = {
                    latitude: rsp.sites[0]?.location?.latitude || 0,
                    longitude: rsp.sites[0]?.location?.longitude || 0
                  };
                  if (this.endMarker) {
                    this.endMarker?.setPosition(position);
                  } else {
                    this.markerOptions.position = position;
                    this.endMarker = await this.mapController?.addMarker(this.markerOptions);
                  }
                }
              } catch (error) {
              }
            })
          Button('搜索', { type: ButtonType.Capsule })
            .padding(10)
            .onClick(() => {
              if (!this.getRoutesLoading) {
                this.getRoutesLoading = true;
                this.getRoutes();
              }
            })
        }
        .height('60vp')
      }
    }
    .margin({ left: 10, right: 10, bottom: 8 })
    .border({ radius: 10 })
  }

  build() {
    NavDestination() {
      Column() {
        this.searchTitle()

        Flex({ justifyContent: FlexAlign.SpaceAround }) {
          ForEach(this.routerClass, (item: string, index: number) => {
            Text(item)
              .fontWeight(this.activeRouterClassIndex === index ? FontWeight.Bolder : FontWeight.Normal)
              .fontColor(this.activeRouterClassIndex === index ? Color.Blue : Color.Gray)
              .onClick(() => {
                this.activeRouterClassIndex = index;
                this.activeRouteIndex = 0;

                this.getRoutes();
              })
          })
        }
        .backgroundColor(Color.White)
        .height(30)

        Stack() {
          // 调用MapComponent组件初始化地图
          MapComponent({ mapOptions: this.mapOption, mapCallback: this.callback })
          this.ListBuilder()
        }
      }
      .padding({ top: this.topRectHeight })
    }
    .hideTitleBar(true)
    .onReady(async (ctx: NavDestinationContext) => {
      let position: mapCommon.LatLng = {
        latitude: (ctx?.pathInfo?.param as RouterParamsLatLng).latitude || 0,
        longitude: (ctx?.pathInfo?.param as RouterParamsLatLng).longitude || 0
      };
      this.markerOptions.position = position;
      this.start = (ctx?.pathInfo?.param as RouterParamsLatLng).localArea;
      this.mapOption = {
        position: {
          target: position,
          zoom: 15
        }
      };
    })
  }
}
