/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License,Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { BreakpointSystem } from '../common/utils/BreakpointSystem';
import { LocalDataManager } from '../common/utils/LocalDataManager';
import { Product } from '../common/viewmodel/ProductModel';
import { OrderOperationStatus } from '../common/viewmodel/OrderModel';
import { StyleConstants } from '../common/constants/StyleConstants';
import { BreakpointConstants } from '../common/constants/BreakpointConstants';
import { Home } from '../home/components/Home';
import { ConversationList } from '../conversation/components/ConversationList';
import { ShopCart } from '../shopcart/components/ShopCart';
import { Personal } from '../personal/components/Personal';
import { buttonInfo, ButtonInfoModel } from '../viewmodel/MainPageData';
import { PageConstants } from '../constants/PageConstants';
import { OrderCount } from '../personal/viewmodel/IconButtonModel';

@Component
export struct MainPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @StorageLink('IndexPage') currentPageIndex: number = 0;
  @State shoppingCartCache: Product[] = [];
  @State shoppingCartList: Product[] = [];
  @State orderCount: OrderCount = {
    payment: 0,
    ship: 0,
    receipt: 0,
    evaluation: 0,
    sale: 0
  };
  @Consume('pageInfo') pageInfos: NavPathStack;
  private breakpointSystem = new BreakpointSystem();
  private localDataManager: LocalDataManager = LocalDataManager.instance();

  aboutToAppear() {
    this.breakpointSystem.register(this.getUIContext());
    this.shoppingCartList = this.shoppingCartCache?.length > 0 ? this.shoppingCartCache : [];
    this.queryOrderList();
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }

  queryShopCart() {
    const shoppingData = this.localDataManager.queryShopCart();
    this.shoppingCartList = shoppingData;
    this.shoppingCartCache = shoppingData;
  }

  queryOrderList() {
    const orderList = this.localDataManager.queryOrderList();
    this.orderCount = {
      payment: orderList.filter(item => item.status === OrderOperationStatus.UN_PAY).length,
      ship: 0,
      receipt: orderList.filter(item => item.status === OrderOperationStatus.DELIVERED).length,
      evaluation: orderList.filter(item => item.status === OrderOperationStatus.RECEIPT).length,
      sale: 0
    };
  }

  onPageShow() {
    this.queryShopCart();
    this.queryOrderList();
  }

  build() {
    Column() {
      Tabs({
        barPosition: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? BarPosition.Start : BarPosition.End,
        index: this.currentPageIndex
      }) {
        TabContent() {
          Home();
        }
        .tabBar(this.BottomNavigation(buttonInfo[PageConstants.HOME_INDEX]));

        TabContent() {
          ConversationList();
        }
        .tabBar(this.BottomNavigation(buttonInfo[PageConstants.NEW_PRODUCT_INDEX]));

        TabContent() {
          ShopCart({
            products: this.shoppingCartList,
            onNeedUpdate: (): void => this.queryShopCart()
          });
        }
        .tabBar(this.BottomNavigation(buttonInfo[PageConstants.SHOP_CART_INDEX]));

        TabContent() {
          Personal({ orderCount: $orderCount });
        }
        .tabBar(this.BottomNavigation(buttonInfo[PageConstants.PERSONAL_INDEX]));
      }
      .barWidth(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
        $r('app.float.bar_width') : StyleConstants.FULL_WIDTH)
      .barHeight(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
        StyleConstants.SIXTY_HEIGHT : $r('app.float.vp_fifty_six'))
      .vertical(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG)
      .scrollable(false)
      .onChange((index: number) => {
        this.currentPageIndex = index;
        if (index === PageConstants.SHOP_CART_INDEX) {
          this.queryShopCart();
        } else if (index === PageConstants.PERSONAL_INDEX) {
          this.queryOrderList();
        }
      });
    }
    .backgroundColor($r('app.color.page_background'))
    .padding({ bottom: AppStorage.get<string>('bottomAvoid') || 0 });
  }

  @Builder
  BottomNavigation(button: ButtonInfoModel) {
    Column({ space: PageConstants.BUTTON_SPACE }) {
      Image(this.currentPageIndex === button.index ? button.selectImg : button.img)
        .objectFit(ImageFit.Contain)
        .width($r('app.float.main_image_size'))
        .height($r('app.float.main_image_size'));
      Text(button.title)
        .fontColor(this.currentPageIndex === button.index ? $r('app.color.focus_color') : Color.Black)
        .opacity(this.currentPageIndex === button.index ? StyleConstants.FULL_OPACITY : StyleConstants.SIXTY_OPACITY)
        .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
        .textAlign(TextAlign.Center)
        .fontSize($r('app.float.micro_font_size'));
    }
    .width(StyleConstants.FULL_WIDTH)
    .height(StyleConstants.FULL_HEIGHT)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center);
  }
}