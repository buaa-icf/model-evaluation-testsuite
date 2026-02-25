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

import { IconButtonModel, MoreFunction } from './IconButtonModel';
import { MineListModel } from './MineListModel';

const ORDER_BUTTON: IconButtonModel[] = [
  new IconButtonModel(
    $r('app.media.ic_credit_card'),
    '待付款',
  ),
  new IconButtonModel(
    $r('app.media.startIcon'),
    '待发货',
  ),
  new IconButtonModel(
    $r('app.media.ic_flat'),
    '待收货',
  ),
  new IconButtonModel(
    $r('app.media.ic_evaluation'),
    '待评价',
  ),
  new IconButtonModel(
    $r('app.media.ic_sale'),
    '退款/售后',
  )
];

const LIST_MODEL: MineListModel[] = [
  new MineListModel(
    $r('app.media.ic_credit_card'),
    $r('app.string.mine_title_about'),
    '1',
    '/aboutUs'
  ),
  new MineListModel(
    $r('app.media.ic_credit_card'),
    $r('app.string.update_password'),
    '2',
    '/updatePwd'
  ),
  new MineListModel(
    $r('app.media.ic_credit_card'),
    $r('app.string.mine_title_quit'),
    '3',
    '/logout'
  )
];

const MORE_FUNC_ITEMS: MoreFunction[] = [
  new MoreFunction('站点查询', $r('app.media.ic_site_query')),
  new MoreFunction('时刻表', $r('app.media.ic_timetable')),
  new MoreFunction('失物招领', $r('app.media.ic_lost_office')),
  new MoreFunction('消息', $r('app.media.ic_func_message')),
  new MoreFunction('客服', $r('app.media.ic_customer_service')),
  new MoreFunction('关于我们', $r('app.media.ic_about'))
]

export { ORDER_BUTTON, LIST_MODEL, MORE_FUNC_ITEMS };
