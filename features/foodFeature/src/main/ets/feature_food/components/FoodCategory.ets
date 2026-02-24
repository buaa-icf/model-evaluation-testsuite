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

import { AnimatedMap } from '../../router_manage/commons/AnimateMap';
import { NavRouterMap } from '../../router_manage/commons/NavRouterMap';
import { NavStackMap } from '../../router_manage/commons/NavStackMap';
import { RouterModule } from '../../router_manage/models/RouterModule';
import { FoodDetail, FoodList, getCategoryListByShop, getFoodListByShop } from '../model/FoodModelData';
import { abilityAccessCtrl, Permissions } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { geoLocationManager } from '@kit.LocationKit';
import { addition, subtraction } from '../../common_utils/utils/MathUtil';
import { Logger } from '../../common_utils/utils/Logger';
import { OrderType } from '../../common_utils/model/OrderType';
import { PermissionsUtil } from '../../common_utils/utils/PermissionsUtil';
import { PreferenceUtil } from '../../common_utils/utils/PreferenceUtil';
import { ShopDetail, shopDetailList } from '../../feature_map/model/ShopModelData';
import { map, mapCommon } from '@kit.MapKit';
import { SegmentButton, SegmentButtonItemTuple, SegmentButtonOptions } from '@kit.ArkUI';
import { deviceInfo } from '@kit.BasicServicesKit';
import { Context } from '@ohos.arkui.UIContext';

let permissions: Array<Permissions> = ['ohos.permission.LOCATION', 'ohos.permission.APPROXIMATELY_LOCATION'];

@Component
export struct FoodCategory {
  @State currentIndex: number = 0;
  private scroller: Scroller = new Scroller();
  @Prop @Watch('watchFoodCategoryOnShow') isFoodCategoryOnShow: boolean = false;
  // 购物车内容
  @LocalStorageLink('choosePrice') choosePrice: number = 0;
  @LocalStorageLink('buyFoods') buyFoods: Map<string, FoodDetail> = new Map<string, FoodDetail>();
  // 订单类型
  @LocalStorageLink('chooseTakeOutAddr') chooseTakeOutAddr: string = '';
  @LocalStorageLink('orderType') orderType: OrderType | undefined = undefined;
  @LocalStorageLink('chooseShop') chooseShop: string = '';
  // 当前页面信息
  @State chickShop: boolean = false;
  @State foodCategoryList: string[] = [];
  @State foodListData: FoodList[] = [];
  @State isGetLocation: boolean = false;
  @State timerId: number | undefined = undefined;
  @State latitude: number = 0;
  @State longitude: number = 0;
  @State chooseShopDistance: number = 0;
  @State singleSelectCapsuleOptions: SegmentButtonOptions = SegmentButtonOptions.capsule({
    buttons: [{ text: '堂食' }, { text: '外卖' }] as SegmentButtonItemTuple,
    multiply: false,
    backgroundBlurStyle: BlurStyle.BACKGROUND_THICK,
    selectedBackgroundColor: $r('app.color.system_green')
  });
  @State @Watch('onSegmentButtonChange') singleSelectCapsuleSelectedIndexes: number[] = [0];
  topRectHeight: string = AppStorage.get<number>('topRectHeight') + 'px';

  async aboutToAppear() {
    if (this.orderType === undefined || this.orderType === OrderType.DINE_IN) {
      this.singleSelectCapsuleSelectedIndexes[0] = 0;
      this.orderType = OrderType.DINE_IN;
    } else {
      this.singleSelectCapsuleSelectedIndexes[0] = 1;
    }
    this.getLocation();
  }

  /**
   * 监测页面显示/隐藏
   */
  watchFoodCategoryOnShow() {
    if (this.isFoodCategoryOnShow) {
      this.getLocation();
    }
  }

  /**
   * 打开定位
   */
  async openLocation() {
    let atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
    let context: Context = this.getUIContext().getHostContext() as Context;
    atManager.requestPermissionOnSetting(context, permissions)
      .then((data: Array<abilityAccessCtrl.GrantStatus>) => {
        if (data[1] === 0) {
          this.getLocation();
          this.isGetLocation = true;
        }
      })
      .catch((err: BusinessError) => {
        console.error('data:' + JSON.stringify(err));
        this.checkLocationPermission();
      });
  }

  /**
   * 校验是否有权限
   */
  private checkLocationPermission() {
    let permissionsUtil = new PermissionsUtil();
    permissionsUtil.checkAccessToken(permissions[1])
      .then((result: abilityAccessCtrl.GrantStatus) => {
        if (result === abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED) {
          this.getLocation();
          this.isGetLocation = true;
          clearInterval(this.timerId);
        } else {
          this.isGetLocation = false;
          permissionsUtil.checkPermissions(permissions, this.getUIContext().getHostContext() as Context);
        }
      });
  }

  // 获取当前定位
  getLocation() {
    let locationChange = (err: BusinessError, location: geoLocationManager.Location) => {
      if (err) {
        this.isGetLocation = false;
        Logger.error('locationChanger: err=' + JSON.stringify(err));
      }
      if (location) {
        this.isGetLocation = true;
        this.latitude = location.latitude;
        this.longitude = location.longitude;
        this.getRecentShop();
      } else {
        this.isGetLocation = false;
      }
    };
    try {
      geoLocationManager.getCurrentLocation(locationChange);
    } catch (err) {
      Logger.error('errCode:' + JSON.stringify(err));
    }
  }

  // 获取最近的商店
  getRecentShop() {
    let shopList: ShopDetail[] = shopDetailList;
    let fromLatLng: mapCommon.LatLng = {
      latitude: this.latitude,
      longitude: this.longitude
    };
    // 如果是第一次进来则找最近的店铺
    if (this.chooseShop === '') {
      let minDistance = 9999999999;
      let minDistanceShop = this.chooseShop;
      for (let i = 0; i < shopList.length; i++) {
        let toLatLng: mapCommon.LatLng = {
          latitude: shopList[i].latitude,
          longitude: shopList[i].longitude
        };
        let distance = map.calculateDistance(fromLatLng, toLatLng);
        Logger.info('店铺【' + shopList[i].name + '】，距离当前【' + distance + '】米');
        if (distance < minDistance) {
          minDistance = distance;
          minDistanceShop = shopList[i].name;
        }
      }
      this.chooseShop = minDistanceShop;
      this.chooseShopDistance = minDistance;
      Logger.info('最近的店铺是【' + minDistanceShop + '】，距离当前【' + minDistance + '】米');
    } else {
      // 如果不是则寻找选中的店铺
      for (let i = 0; i < shopList.length; i++) {
        if (shopList[i].name === this.chooseShop) {
          let toLatLng: mapCommon.LatLng = {
            latitude: shopList[i].latitude,
            longitude: shopList[i].longitude
          };
          this.chooseShopDistance = map.calculateDistance(fromLatLng, toLatLng);
        }
      }
    }
    // 数据加载 todo 校验当前店铺购物车中商品是否存在
    this.foodCategoryList = getCategoryListByShop(this.chooseShop);
    this.foodListData = getFoodListByShop(this.chooseShop);
  }

  onSegmentButtonChange() {
    if (this.singleSelectCapsuleSelectedIndexes[0] === 0) {
      this.orderType = OrderType.DINE_IN;
    } else {
      this.orderType = OrderType.TAKEOUT;
      if (this.chooseTakeOutAddr === '') {
        RouterModule.push({
          stackName: NavStackMap.MAIN_STACK,
          url: NavRouterMap.PAGE_TAKE_OUT,
          animateSwitch: AnimatedMap.ON,
        });
      }

    }
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Text('美食列表').fontWeight(600).fontSize(18).alignSelf(ItemAlign.Start).margin({ left: 15, top: 20 });
        }.justifyContent(FlexAlign.Start).width('100%').height(50);

        Row() {
          if (this.orderType === OrderType.TAKEOUT) {
            Column() {
              Row() {
                Text(this.chooseTakeOutAddr).margin({ left: 15 });
                Image($r('app.media.ic_public_arrow_right')).height(25).width(25).margin({ left: 5 });
              }.onClick(() => {
                RouterModule.push({
                  stackName: NavStackMap.MAIN_STACK,
                  url: NavRouterMap.PAGE_TAKE_OUT,
                  animateSwitch: AnimatedMap.ON,
                });
              });

              Row() {
                Image($r('app.media.ic_public_postback')).height(15).width(15).margin({ right: 5 })
                  .onClick(() => {
                    RouterModule.push({
                      stackName: NavStackMap.MAIN_STACK,
                      url: NavRouterMap.PAGE_SHOP_LIST,
                      animateSwitch: AnimatedMap.ON,
                    });
                  });
                Text(this.chooseShop + ' 配送').fontSize(12).fontColor(Color.Gray);
              };

            };
          } else {
            Column() {
              if (!this.isGetLocation) {
                Row() {
                  Text('开启定位').onClick(async () => {
                    let productModelInfo: string = deviceInfo.productModel;
                    if (productModelInfo === 'emulator') {
                      PreferenceUtil.showToastMessage('请使用真机运行', this.getUIContext());
                    } else {
                      this.openLocation();
                    }
                  });
                }
                .justifyContent(FlexAlign.Center)
                .backgroundColor($r('app.color.system_green'))
                .height('100%')
                .width(100);
              } else {
                Row() {
                  Text(this.chooseShop).margin({ left: 15 });
                  Image($r('app.media.ic_public_arrow_right')).height(25).width(25).margin({ left: 5 });
                }.onClick(() => {
                  RouterModule.push({
                    stackName: NavStackMap.MAIN_STACK,
                    url: NavRouterMap.PAGE_SHOP_LIST,
                    animateSwitch: AnimatedMap.ON,
                  });
                });

                Text('距离您' + this.chooseShopDistance.toFixed(0) + '米').fontSize(12).fontColor(Color.Gray);
              }

            };
          }

          SegmentButton({
            options: this.singleSelectCapsuleOptions,
            selectedIndexes: $singleSelectCapsuleSelectedIndexes
          }).width(100).margin({ right: 15 })
            .onClick(() => {
              Logger.error('$singleSelectCapsuleSelectedIndexes = ' + this.singleSelectCapsuleSelectedIndexes);
            });


        }.justifyContent(FlexAlign.SpaceBetween).width('100%').height(40).margin({ top: 15 });

        Stack({ alignContent: Alignment.BottomStart }) {
          Row() {
            // 左侧导航栏
            this.barBuilder();
            // 右侧详情
            List({ scroller: this.scroller }) {
              ForEach(this.foodCategoryList, (item: string) => {
                ListItem() {
                  Column() {
                    this.titleBuilder(item);
                    this.foodListBuilder(item);
                  };
                };
              }, (item: string) => JSON.stringify(item));
            }
            .height('100%')
            .width('calc(100% - 100vp)')
            .padding(16)
            .scrollBar(BarState.Off)
            .onScrollIndex((start, end) => {
              this.currentIndex = start;
            });
          }.width('100%').layoutWeight(1);


          if (this.chickShop) {
            Column() {
              Column() {
                Row() {
                  Image($r('app.media.ic_public_delete')).width(14).height(14)
                    .onClick(() => {
                      this.buyFoods.clear();
                      this.choosePrice = 0;
                      this.chickShop = false;
                    });
                  Text('清空').fontSize(14).margin({ left: 3, right: 8 })
                    .onClick(() => {
                      this.buyFoods.clear();
                      this.choosePrice = 0;
                      this.chickShop = false;
                    });
                }.justifyContent(FlexAlign.End).width('100%').height(40);


                Divider();
                this.shopDetailBuilder();
              }.borderRadius({ topLeft: 16, topRight: 16 }).borderWidth({ top: 0.5 }).borderColor(Color.Gray);

              this.shopBuilder();
            }.width('100%')
            .backgroundColor(Color.White)
            .borderRadius(8);
          } else {
            this.shopBuilder();
          }
        };

      }.width('100%').height('calc(100% - 105vp)');
    }.hideTitleBar(true).backgroundColor(Color.White).margin({ top: this.topRectHeight });
  }

  @Builder
  titleBuilder(item: string) {
    Row() {
      Text(item).fontSize(18).fontColor($r('app.color.system_green')).fontWeight(FontWeight.Bold);
      Blank();
    }
    .width('100%')
    .padding({ top: 16, bottom: 16 });
  }

  @Builder
  barBuilder() {
    Column() {
      ForEach(this.foodCategoryList, (item: string, index: number) => {
        Column() {
          Row({ space: 4 }) {
            Image(this.currentIndex === index ? $r('app.media.icon_selected') : $r('app.media.icon_unselected'))
              .width(10)
              .height(10);
            Text(item).fontColor(this.currentIndex === index ? $r('app.color.system_green') : Color.Black).fontSize(12);
          }
          .onClick(() => {
            this.currentIndex = index;
            this.scroller.scrollToIndex(this.currentIndex);
          })
          .padding({
            top: 20,
            bottom: 20,
          });

          Divider().height(1);
        }.backgroundColor(this.currentIndex === index ? Color.White : null);
      }, (item: string) => JSON.stringify(item));
    }.height('100%').width(100).backgroundColor($r('app.color.system_bg_white'));
  }

  @Builder
  foodListBuilder(category: string) {
    List() {
      ForEach(getFoodListDataMap(this.foodListData).get(category), (foodDetail: FoodDetail) => {
        ListItem() {
          Row() {
            Image($r(foodDetail.pic)).height(60).width(60);
            Column() {
              Text(foodDetail.title).fontWeight(600).width('100%');
              Text(foodDetail.desc).fontSize(12).fontColor($r('app.color.food_des_color')).width('100%');
              Text(foodDetail.label).fontSize(12).width('100%');
              Row() {
                Text(foodDetail.price + '').fontWeight(600).fontSize(16);

                Row() {
                  this.buyNumBuilder(foodDetail);
                };
              }.width('100%').height(30).justifyContent(FlexAlign.SpaceBetween);

            }.width('calc(100% - 70vp)')
            .justifyContent(FlexAlign.Start)
            .padding({ top: 5, bottom: 5 })
            .margin({ left: 10 });
          }.height(100)
          .onClick(() => {
            RouterModule.push({
              stackName: NavStackMap.MAIN_STACK,
              url: NavRouterMap.PAGE_FOOD_DETAIL,
              animateSwitch: AnimatedMap.ON,
              param: JSON.stringify(foodDetail)
            });
          });
        };
      }, (item: FoodDetail) => JSON.stringify(item.id));
    };
  }

  @Builder
  shopDetailBuilder() {
    if (this.buyFoods.size > 0) {
      List() {
        ForEach(getBuyFoods(this.buyFoods), (foodDetail: FoodDetail) => {
          ListItem() {
            Row() {
              Image($r(foodDetail.pic)).height(40).width(40).margin({ left: 15 });
              Column() {
                Row() {
                  Text(foodDetail.title);
                }.width('100%');

                Row() {
                  Text(foodDetail.label).fontSize(12);
                }.width('100%');

                Row() {
                  Text('￥' + foodDetail.price * foodDetail.buyNum + '').fontSize(16).fontWeight(600);

                  Row() {
                    this.buyNumBuilder(foodDetail);
                  }
                  .justifyContent(FlexAlign.SpaceBetween)
                  .margin({ right: 65 });

                }.width('100%').height(30)
                .justifyContent(FlexAlign.SpaceBetween);

              }
              .justifyContent(FlexAlign.Start)
              .padding({ top: 5, bottom: 5 })
              .margin({ left: 10 });
            }
            .width('100%')
            .height(80)
            .borderWidth({ top: 2 })
            .borderColor($r('app.color.border_color'))
            .onClick(() => {
              RouterModule.push({
                stackName: NavStackMap.MAIN_STACK,
                url: NavRouterMap.PAGE_FOOD_DETAIL,
                animateSwitch: AnimatedMap.ON,
                param: JSON.stringify(foodDetail)
              });
            });
          };
        }, (item: FoodDetail) => JSON.stringify(item.id));
      };
    }
  }

  @Builder
  buyNumBuilder(foodDetail: FoodDetail) {
    if (this.buyFoods.get(foodDetail.id)) {
      Image($r('app.media.ic_public_remove'))
        .width(25).height(25).objectFit(ImageFit.Fill)
        .onClick(() => {
          let item = this.buyFoods.get(foodDetail.id);
          if (item) {
            if (item.buyNum > 1) {
              item.buyNum--;
              this.buyFoods.set(foodDetail.id, item);
              this.choosePrice = subtraction(this.choosePrice, foodDetail.price);
              if (this.choosePrice === 0) {
                this.chickShop = false;
              }
            } else if (item.buyNum === 1) {
              item.buyNum--;
              this.buyFoods.delete(foodDetail.id);
              this.choosePrice = subtraction(this.choosePrice, foodDetail.price);
              if (this.choosePrice === 0) {
                this.chickShop = false;
              }
            } else {
              // 提示最低不能低于0
            }
          }
        });
    }

    if (this.buyFoods.get(foodDetail.id)) {
      Text(this.buyFoods.get(foodDetail.id)?.buyNum + '').fontSize(16).margin({ left: 10, right: 10 });
    }

    Image($r('app.media.ic_public_add_norm'))
      .width(25).height(25).objectFit(ImageFit.Fill)
      .onClick(() => {
        this.choosePrice = addition(this.choosePrice, foodDetail.price);
        let item = this.buyFoods.get(foodDetail.id);
        if (item) {
          item.buyNum++;
          this.buyFoods.set(foodDetail.id, item);
        } else {
          foodDetail.buyNum = 1;
          this.buyFoods.set(foodDetail.id, foodDetail);
        }
      });
  }

  @Builder
  shopBuilder() {
    Row() {
      Row() {
        Image($r('app.media.ic_public_shop')).height(40).width(40).margin({ left: 15 })
          .onClick(() => {
            this.chickShop = !this.chickShop;
          });
        Text() {
          Span('￥');
          Span(this.choosePrice + '');
        }.fontSize(16);
      };

      Row() {
        Text('选好了')
          .fontColor(Color.White)
          .onClick(() => {
            RouterModule.push({
              stackName: NavStackMap.MAIN_STACK,
              url: NavRouterMap.PAGE_ORDER_PREVIEW,
              animateSwitch: AnimatedMap.ON
            });
          });
      }
      .justifyContent(FlexAlign.Center)
      .backgroundColor($r('app.color.system_green'))
      .height('80%')
      .width(120)
      .borderRadius(24)
      .margin({ right: 16 });
    }
    .height(50)
    .width('100%')
    .backgroundColor(Color.White)
    .justifyContent(FlexAlign.SpaceBetween)
    .borderWidth({ top: 1 })
    .borderColor($r('app.color.system_bg_white'))
    .visibility(this.choosePrice === 0 ? Visibility.Hidden : Visibility.Visible);
  }
}

export function getBuyFoods(map: Map<string, FoodDetail>) {
  let foods: FoodDetail[] = [];
  map.forEach((v: FoodDetail, k: string) => {
    foods.push(v);
  });
  return foods;
}

function getFoodListDataMap(data: FoodList[]): Map<string, FoodDetail[]> {
  const map = new Map<string, FoodDetail[]>();
  data.forEach(item => {
    map.set(item.category, item.list);
  });
  return map;
}