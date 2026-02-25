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

import { Order,Status } from '../viewmodel/order'

export const ORDER_DATA: Array<Order> = [
  {
    time: '2024-11-0519:30',
    status: Status.Unpaid,
    pictureUrl: 'app.media.pic',
    type: '一寸（高清精修图）',
    pictureSize: '295x413px',
    price: '6.99'
  },
  {
    time: '2024-11-0519:30',
    status: Status.Unpaid,
    pictureUrl: 'app.media.pic',
    type: '二寸（高清精修图）',
    pictureSize: '295x413px',
    price: '6.99'
  },
  {
    time: '2024-11-0519:30',
    status: Status.Paid,
    pictureUrl: 'app.media.pic',
    type: '一寸（高清精修图）',
    pictureSize: '295x413px',
    price: '6.99'
  }
]