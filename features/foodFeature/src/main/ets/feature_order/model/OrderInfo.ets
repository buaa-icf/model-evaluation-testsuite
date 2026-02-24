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

import { OrderType } from '../../common_utils/model/OrderType';
import { FoodDetail } from '../../feature_food/model/FoodModelData';

export class OrderDetail {
  orderId: string;
  price: number;
  orderType: OrderType | undefined;
  orderShop: string;
  takeOutAddress?: string;
  orderTime: string;
  orderStatus: OrderStatus;
  orderItem: FoodDetail[];

  constructor(orderId: string, price: number, orderType: OrderType | undefined, orderShop: string,
    takeOutAddress: string,
    orderTime: string, orderStatus: OrderStatus, orderItem: FoodDetail[]) {
    this.orderId = orderId;
    this.price = price;
    this.orderType = orderType;
    this.orderShop = orderShop;
    this.takeOutAddress = takeOutAddress;
    this.orderTime = orderTime;
    this.orderStatus = orderStatus;
    this.orderItem = orderItem;
  }
}

export enum OrderStatus {
  UN_PAY, // 未支付
  COMMITED, // 已提交
  CANCELED, // 已取消
}

export function getOrderStatusName(orderStatus: OrderStatus): string {
  let str: string = '';
  switch (orderStatus) {
    case OrderStatus.UN_PAY:
      str = '未支付';
      break;
    case OrderStatus.COMMITED:
      str = '处理中';
      break;
    case OrderStatus.CANCELED:
      str = '已取消';
      break;
  }
  return str;
}