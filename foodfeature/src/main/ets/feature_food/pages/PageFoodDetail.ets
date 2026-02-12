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

import { addition, multiply } from '../../common_utils/utils/MathUtil';
import { NavRouterMap } from '../../router_manage/commons/NavRouterMap';
import { NavStackMap } from '../../router_manage/commons/NavStackMap';
import { RouterModule } from '../../router_manage/models/RouterModule';
import { FoodDetail } from '../model/FoodModelData';

@Builder
export function PageFoodDetailBuilder() {
  PageFoodDetail();
}

@Component
export struct PageFoodDetail {
  @State foodDetail: FoodDetail = new FoodDetail();
  @State buyNum: number = 1;
  @LocalStorageLink('choosePrice') choosePrice: number = 0;
  @LocalStorageLink('buyFoods') buyFoods: Map<string, FoodDetail> = new Map<string, FoodDetail>();
  topRectHeight: string = AppStorage.get<number>('topRectHeight') + 'px';
  bottomRectHeight: string = AppStorage.get<number>('bottomRectHeight') + 'px';

  aboutToAppear(): void {
    const paramList: string[] = RouterModule.getNavParam({
      stackName: NavStackMap.MAIN_STACK,
      url: NavRouterMap.PAGE_FOOD_DETAIL,
    });

    if (paramList?.length && paramList[paramList.length - 1]) {
      this.foodDetail = JSON.parse(paramList[paramList.length - 1]);
    }
  }

  build() {
    NavDestination() {
      Row() {
        Stack({ alignContent: Alignment.BottomStart }) {
          Column() {
            Image($r(this.foodDetail.pic))
              .height('40%').width('100%').objectFit(ImageFit.Fill);
            Column() {
              Text(this.foodDetail.title)
                .fontSize(16);
            }.height('60%');

          }
          .width('100%')
          .height('100%');

          // 悬浮购物车
          Column() {
            Row() {
              Text('￥' + this.foodDetail.price + '').fontSize(16).fontWeight(600);

              Row() {
                Image($r('app.media.ic_public_remove'))
                  .width(25).height(25).objectFit(ImageFit.Fill)
                  .onClick(() => {
                    if (this.buyNum > 1) {
                      this.buyNum--;
                    }
                  });
                Text(this.buyNum + '').fontSize(16).margin({ left: 10, right: 10 });
                Image($r('app.media.ic_public_add_norm'))
                  .width(25).height(25).objectFit(ImageFit.Fill)
                  .onClick(() => {
                    this.buyNum++;
                  });
              }.justifyContent(FlexAlign.SpaceBetween);

            }.layoutWeight(1)
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween);

            Row() {
              Text('加入购物车');
            }
            .justifyContent(FlexAlign.Center)
            .backgroundColor($r('app.color.system_green'))
            .width('100%')
            .layoutWeight(1)
            .borderRadius(16)
            .onClick(() => {
              this.foodDetail.buyNum = this.buyNum;

              this.choosePrice = addition(this.choosePrice, multiply(this.foodDetail.price, this.foodDetail.buyNum));
              let exist = this.buyFoods.get(this.foodDetail.id);
              if (exist) {
                exist.buyNum += this.buyNum;
                this.buyFoods.set(this.foodDetail.id, exist);
              } else {
                this.buyFoods.set(this.foodDetail.id, this.foodDetail);
              }
              RouterModule.pop(NavStackMap.MAIN_STACK);
            });
          }
          .height(90)
          .width('100%')
          .padding({ left: '5%', right: '5%' })
          .borderWidth({ top: 2 })
          .borderColor($r('app.color.border_color'));
        }.height('100%');
      }
      .height('100%');
    }
    .title('美食详情')
    .padding({ bottom: this.bottomRectHeight, top: this.topRectHeight });
  }
}