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

import { DragListItemModel } from '../viewmodel/DragListItemModel';
import { uniformTypeDescriptor } from '@kit.ArkData';

@Component
export struct DragListItem {
  @ObjectLink item: DragListItemModel;
  @Link index: number;

  build() {
    Row() {
      Image(this.item.pixelMap)
        .objectFit(ImageFit.Cover)
        .onDragStart((event: DragEvent) => {
          this.index = this.item.index;
        });
    }
    .width(164)
    .borderWidth(1)
    .borderColor(Color.White)
    .height(180)
    .draggable(true)
    .allowDrop([uniformTypeDescriptor.UniformDataType.IMAGE]);
  }
}