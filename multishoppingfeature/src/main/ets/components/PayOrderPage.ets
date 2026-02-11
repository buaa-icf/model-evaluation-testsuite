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

import { PayOrder } from './PayOrder';
import { LocalDataManager } from '../utils/LocalDataManager';
import { Order } from '../viewmodel/OrderModel';
import { OrderParam } from '../viewmodel/OrderModel';

@Builder
export function PayOrderPageBuilder() {
  PayOrderPage();
}

@Component
struct PayOrderPage {
  @Consume('orderList') data: Order[];
  @State totalPrice: number = 0;
  @Consume('pageInfo') pageInfos: NavPathStack;
  private localDataManager: LocalDataManager = LocalDataManager.instance();

  aboutToAppear() {
    const params = this.pageInfos.getParamByName('PayOrderPage') as Array<object>;
    let orderParams: OrderParam = params[0] ? (params[0] as OrderParam) : {};
    let order: Order = orderParams.order as Order;
    let orderIds: string[] = orderParams.orderIds as string[];
    if (order) {
      this.data = [order];
    }
    this.totalPrice = this.data.reduce((sum, i) => {
      return sum + i.price * i.count;
    }, 0);
  }

  build() {
    NavDestination() {
      Column() {
        PayOrder({
          totalPrice: $totalPrice,
        });
      };
    }
    .hideTitleBar(true);
  }
}