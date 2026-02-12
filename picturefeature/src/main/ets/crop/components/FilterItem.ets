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

import { FilterImageItem, FilterType } from '../viewmodel/FilterImageItem';

@Component
export struct FilterItem {
  @ObjectLink filter: FilterImageItem;
  @Prop activeFilterType: FilterType = FilterType.ORIGIN;

  build() {
    Column() {
      Image(this.filter.pixelImage)
        .objectFit(ImageFit.Contain)
        .margin({ bottom: 10 });
      Text(this.filter.name)
        .fontSize(12)
        .fontColor(this.filter.type === this.activeFilterType ? '#0a59f7' : Color.Gray);
    }
    .width(60)
    .height(60);
  }
}