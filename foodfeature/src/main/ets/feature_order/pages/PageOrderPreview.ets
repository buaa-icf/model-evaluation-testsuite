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

import { FoodDetail } from '../../feature_food/model/FoodModelData';
import { getBuyFoods } from '../../feature_food/components/FoodCategory';
import { UIContext } from '@kit.ArkUI';
import { Logger } from '../../common_utils/utils/Logger';
import { OrderType } from '../../common_utils/model/OrderType';
import { PreferenceUtil } from '../../common_utils/utils/PreferenceUtil';
import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';
import { OrderDetail, OrderStatus } from '../model/OrderInfo';
import { AnimatedMap } from '../../router_manage/commons/AnimateMap';
import { NavRouterMap } from '../../router_manage/commons/NavRouterMap';
import { NavStackMap } from '../../router_manage/commons/NavStackMap';
import { RouterModule } from '../../router_manage/models/RouterModule';

@Builder
export function PageOrderPreviewBuilder() {
  PageOrderPreview();
}

@Component
export struct PageOrderPreview {
  @LocalStorageLink('chooseTakeOutAddr') chooseTakeOutAddr: string = '';
  @LocalStorageLink('orderType') orderType: OrderType | undefined = undefined;
  @LocalStorageLink('chooseShop') chooseShop: string = '';
  @LocalStorageLink('choosePrice') choosePrice: number = 0;
  @LocalStorageLink('buyFoods') buyFoods: Map<string, FoodDetail> = new Map<string, FoodDetail>();
  @StorageLink('selectedIndex') selectedIndex: number = 0;
  @State enableLoading: boolean = false;
  @State isTakeOut: boolean = false;
  topRectHeight: string = AppStorage.get<number>('topRectHeight') + 'px';
  bottomRectHeight: string = AppStorage.get<number>('bottomRectHeight') + 'px';
  private context = this.getUIContext().getHostContext() as common.UIAbilityContext;

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        Column() {
          // 店铺
          Row() {
            Row() {
              Text(this.chooseShop).margin({ left: 15 });
              Image($r('app.media.ic_public_arrow_right')).height(15).width(15).margin({ left: 5 });
            }.onClick(() => {

            });

            Toggle({ type: ToggleType.Switch, isOn: false });
          }.commonStyle().height(60).justifyContent(FlexAlign.SpaceBetween);

          // 外卖/堂食
          this.buildDineIn();
          this.buildTakeOut();

          // 商品列表
          Scroll() {
            Column() {
              ForEach(getBuyFoods(this.buyFoods), (foodDetail: FoodDetail) => {
                Row() {
                  Image($r(foodDetail.pic)).height(50).objectFit(ImageFit.Fill).layoutWeight(1);
                  Column() {
                    Row() {
                      Text(foodDetail.title).fontSize(16).fontWeight(500);
                      Text('￥' + foodDetail.price).fontSize(16).fontWeight(500);
                    }.width('100%').justifyContent(FlexAlign.SpaceBetween);

                    Row() {
                      Text(foodDetail.desc).fontColor(Color.Gray);
                      Text('x' + foodDetail.buyNum + '').fontColor(Color.Gray);
                    }.width('100%').justifyContent(FlexAlign.SpaceBetween);

                  }.layoutWeight(6);
                }.height(50).width('100%');
              }, (item: FoodDetail) => JSON.stringify(item.id));
            }.commonStyle();
          }
          .scrollable(ScrollDirection.Vertical)
          .edgeEffect(EdgeEffect.Fade)
          .commonStyle()
          .padding(16)
          .scrollBar(BarState.Off);

          // 优惠券
          // 支付渠道
          // 备注

        }.height('100%');

        // 提交订单
        Row() {
          Row() {
            Text('待付款').margin({ left: 10 });
            Text('￥' + this.choosePrice).fontSize(18).fontWeight(500);
          };

          Row() {
            Text('付款');
          }
          .justifyContent(FlexAlign.Center)
          .height('100%')
          .width(100)
          .backgroundColor($r('app.color.system_green'))
          .onClick(async () => {
            // 模拟付款
            this.enableLoading = true;

            setTimeout(() => {
              this.enableLoading = false;
              // 生成订单
              let key = Date.parse(new Date().toString()) + '';
              let value: FoodDetail[] = [];
              this.buyFoods.forEach((detail: FoodDetail) => {
                value.push(detail);
              });
              Logger.info('key is :' + key);
              Logger.info('value is :' + JSON.stringify(value));

              let dataPreferences: preferences.Preferences | null =
                PreferenceUtil.getPreference(this.context, 'food.order');
              dataPreferences.putSync(key,
                JSON.stringify(new OrderDetail('FD' + key, this.choosePrice, this.orderType, this.chooseShop,
                  this.chooseTakeOutAddr, key, OrderStatus.COMMITED, value)));
              dataPreferences.flush();

              // 清理购物车
              this.choosePrice = 0;
              this.buyFoods.clear();

              // 跳转订单页
              this.selectedIndex = 2;
              RouterModule.push({
                stackName: NavStackMap.MAIN_STACK,
                url: NavRouterMap.PAGE_MAIN,
                animateSwitch: AnimatedMap.ON,
              });

              PreferenceUtil.showToastMessage('下单成功', this.getUIContext());
            }, 2000);
          });
        }
        .height(70)
        .justifyContent(FlexAlign.SpaceBetween)
        .borderWidth({ top: 1 })
        .borderColor($r('app.color.system_bg_white'))
        .width('100%')
        .backgroundColor(Color.White);

        LoadingProgress()
          .color(Color.Gray)
          .width(100)
          .margin({ bottom: 200 })
          .visibility(this.enableLoading ? Visibility.Visible : Visibility.Hidden);

      }.width('100%');

    }.title('订单结算')
    .backgroundColor($r('app.color.system_bg_white'))
    .padding({ bottom: this.bottomRectHeight, top: this.topRectHeight });

  }

  @Builder
  buildTakeOut() {
    if (this.orderType === OrderType.TAKEOUT) {
      Column() {
        Row() {
          Text('预计送达时间');
          Row() {
            Text('18:30').fontColor(Color.Gray);
            Image($r('app.media.ic_public_arrow_right')).height(20).width(20).margin({ left: 5 });
          };
        }.justifyContent(FlexAlign.SpaceBetween).width('100%').layoutWeight(1).padding(10);

        Row() {
          Text('送达地址: ' + this.chooseTakeOutAddr);
        }.justifyContent(FlexAlign.SpaceBetween).width('100%').layoutWeight(1).padding(10);
      }.commonStyle().height(100);
    }
  }

  @Builder
  buildDineIn() {
    // 外卖/堂食
    if (this.orderType === OrderType.DINE_IN) {
      Column() {
        Row() {
          Text('取餐时间');
          Row() {
            Text('18:30').fontColor(Color.Gray);
            Image($r('app.media.ic_public_arrow_right')).height(20).width(20).margin({ left: 5 });
          };
        }.justifyContent(FlexAlign.SpaceBetween).width('100%').layoutWeight(1).padding(10);

        Row() {
          Row() {
            Toggle({ type: ToggleType.Checkbox, isOn: !this.isTakeOut }).selectedColor($r('app.color.system_green'))
              .onChange((isOn: boolean) => {
                if (isOn) {
                  this.isTakeOut = !this.isTakeOut;
                }
              });
            Text('店内堂食');
          }.height('100%')
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center);


          Row() {
            Toggle({ type: ToggleType.Checkbox, isOn: this.isTakeOut }).selectedColor($r('app.color.system_green'))
              .onChange((isOn: boolean) => {
                if (isOn) {
                  this.isTakeOut = !this.isTakeOut;
                }
              });
            Text('打包带走');
          }
          .layoutWeight(1)
          .height('100%')
          .justifyContent(FlexAlign.Center)
          .borderWidth({ left: 2 })
          .borderColor($r('app.color.system_bg_white'));

        }.width('100%').layoutWeight(1)
        .borderWidth({ top: 2 })
        .borderColor($r('app.color.system_bg_white'));
      }.commonStyle().height(100);
    }
  }

  @Builder
  customDialogComponent() {
    customDialogBuilder(this.getUIContext());
  }

  @Styles
  commonStyle() {
    // 店铺
    .backgroundColor(Color.White)
    .width('90%')
    .margin({ top: 10, left: '5%', right: '5%' })
    .padding(10)
    .borderRadius(8);
  }

  @Builder
  NavigationTitle() {
    Row() {
      Text('订单结算')
        .fontSize(18)
        .lineHeight(50);

    }.width('100%').height(50);
  }
}

let customDialogId: number = 1;

@Builder
function customDialogBuilder(uiContext: UIContext) {
  Column() {
    Text('Custom dialog Message').fontSize(10).onClick(() => {
      uiContext.getPromptAction().closeCustomDialog(customDialogId);
    });
  };
}