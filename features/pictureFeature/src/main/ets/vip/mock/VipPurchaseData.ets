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

import { PaidPackageItem } from '../viewmodel/VipPurchase';

export const paidPackageData: PaidPackageItem[] = [
  {
    title: '月度会员',
    discount: '15',
    price: '25',
    isHidePrice: false
  },
  {
    title: '季度会员',
    discount: '45',
    price: '75',
    isHidePrice: false
  },
  {
    title: '年度会员',
    discount: '180',
    price: '300',
    isHidePrice: false
  },
];

export const advertDescriptionData: string[] = ['美化素材', '视频剪辑', '高清人像', '相机特效'];