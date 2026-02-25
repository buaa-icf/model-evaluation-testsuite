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

import { RouteMap } from '../../common/constants/RouteMap'
import { ModuleEntryItem } from '../viewmodel/ModuleEntryItem'

export const moduleEntryData: ModuleEntryItem[] = [
  {
    id: 'edit',
    name: '图片精修',
    selectImgNum: 1,
    needSelectImg: true,
    icon: $r('app.media.edit'),
    routePath: RouteMap.PIC_CROP
  },
  {
    id: 'stitch',
    name: '拼图',
    routePath: RouteMap.PIC_STITCH,
    needSelectImg: true,
    selectImgNum: 2,
    icon: $r('app.media.stitch')
  },
  {
    id: 'crop',
    name: '照片裁剪',
    routePath: RouteMap.PIC_CROP,
    needSelectImg: true,
    selectImgNum: 1,
    icon: $r('app.media.crop')
  },
  {
    id: 'vip',
    name: '会员尊享',
    routePath: RouteMap.VIP_PURCHASE,
    selectImgNum: 1,
    icon: $r("app.media.vip")
  }
]