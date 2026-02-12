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

import { OrderDetailList } from './OrderDetailList';
import { LocalDataManager } from '../../common/utils/LocalDataManager';
import { Order } from '../../common/viewmodel/OrderModel';
import { Commodity } from '../../common/viewmodel/CommodityModel';

@Builder
export function OrderDetailListPageBuilder() {
  OrderDetailListPage();
}

@Component
struct OrderDetailListPage {
  @Consume('orderList') orderList: Order[];
  @Provide commodityList: Commodity[] = [];
  @Provide currentTabIndex: number = 0;
  @Consume('pageInfo') pageInfo: NavPathStack;
  private localDataManager: LocalDataManager = LocalDataManager.instance();

  aboutToAppear() {
    const param = this.pageInfo.getParamByName('OrderDetailListPage') as Array<Object>;
    this.currentTabIndex = param[0] ? (param[0] as number) : 0;

    this.orderList = this.localDataManager.queryOrderList();
    this.commodityList = this.localDataManager.queryCommodityList();
  }

  build() {
    NavDestination() {
      Column() {
        OrderDetailList();
      };
    }
    .hideTitleBar(true);
  }
}