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

import { ConfirmOrder } from './ConfirmOrder';
import { Order } from '../viewmodel/OrderModel';
import { Logger } from '../utils/Logger';
import { PersonInfo } from '../viewmodel/OrderModel';

@Builder
export function ConfirmOrderPageBuilder() {
  ConfirmOrderPage();
}

@Component
struct ConfirmOrderPage {
  @Provide('amount') amount: number = 0;
  @Consume('orderList') orderList: Order[];
  @State address: PersonInfo = {};
  @Consume('pageInfo') pageInfos: NavPathStack;

  aboutToAppear() {
    this.orderList = [];
    const params = this.pageInfos.getParamByName('ConfirmOrderPage') as Array<object>;
    let orderList: Order[] = params[0] ? (params[0] as Array<Order>) : [];

    for (let index = 0; index < orderList.length; index++) {
      let orderData: Order = {
        orderId: orderList[index].orderId,
        commodityId: orderList[index].commodityId,
        price: orderList[index].price,
        count: orderList[index].count,
        specifications: orderList[index].specifications,
        image: orderList[index].image,
        description: orderList[index].description,
        title: orderList[index].title
      };
      this.orderList.push(orderData);
    }
    let res: PersonInfo = AppStorage.get<PersonInfo>('currentAddress') || {};
    if (Object.keys(res).length > 0) {
      this.address = res;
    }

    Logger.info('aboutToAppear orderList length: ' + this.orderList.length);
    this.amount = this.orderList.reduce((s: number, item: Order) => s + item.price * item.count, 0);
  }

  build() {
    NavDestination() {
      Column() {
        ConfirmOrder();
      };
    }
    .hideTitleBar(true);
  }
}