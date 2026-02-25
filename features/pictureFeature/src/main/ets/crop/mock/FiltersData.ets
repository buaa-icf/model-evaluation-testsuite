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

import { FilterImageItem, FilterType } from '../viewmodel/FilterImageItem'

export const filtersData: FilterImageItem[] = [
  new FilterImageItem(undefined, '原图', FilterType.ORIGIN),
  new FilterImageItem(undefined, '浪漫', FilterType.PINK),
  new FilterImageItem(undefined, '黑白', FilterType.GRAY_FILTER),
  new FilterImageItem(undefined, '明亮', FilterType.BRIGHT_FILTER),
]

export const filterTypeArr = ['滤镜', '美颜', '补妆', '贴纸']