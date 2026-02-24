/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

import { StyleConstants } from '../../commons/basic/constants/StyleConstants';
import { RouterMange } from '../../commons/router/utils/RouterMange';
import ItemData from '../model/ItemData';
import mainViewModel from '../model/MainViewModel';

// @Entry
@Component
export struct Service {
  @Consume('topRectHeight') topRectHeight: string

  build() {
    NavDestination() {
      List() {
        ListItem() {
          Flex({ direction: FlexDirection.Column }) {
            SearchBuilder(this.topRectHeight)
            FirstGridBuilder($r('app.string.region_exclusive'), mainViewModel.getFirstGridData())
            FirstGridBuilder($r('app.string.insurance_finance'), mainViewModel.getSecondGridData())
            FirstGridBuilder($r('app.string.vehicle_owner_service'), mainViewModel.getThirdGridData())
            FirstGridBuilder($r('app.string.common_tools'), mainViewModel.getFourGridData())
          }
        }
      }
      .height(StyleConstants.FULL_PARENT)
      .scrollBar(BarState.Off)
    }.backgroundColor(Color.White).hideTitleBar(true)
  }
}

@Builder
function SearchBuilder(top: string) {
  Column() {
    Search({ placeholder: '租房' })
      .searchIcon({ src: $r('app.media.ic_search') })
      .focusOnTouch(false)
      .onClick(() => {
        RouterMange.pushPathByName('HomeSearch', null)
      })
  }
  .width('95%')
  .padding({ top: top, left: 20 })
}

class TmpClass{
  count:string = 'aa'
}

@Builder
function FirstGridBuilder(title: Resource, items: ItemData[]) {
  Column(){
    Text(title)
      .width(StyleConstants.FULL_PARENT)
      .padding(StyleConstants.SERVICE_TITLE_PADDING)
    Grid() {
      ForEach(items, (item: ItemData) => {
        GridItem() {
          Column() {
            Image(item.img)
              .width($r('app.float.service_grid_img_width'))
              .height($r('app.float.service_grid_img_height'))
              .onClick(() => {})
            Text(item.title)
              .fontSize($r('app.float.service_grid_text_font_size'))
          }
          .width($r('app.string.service_grid_item_width'))
        }
      }, (item: ItemData) => JSON.stringify(item))
    }
    .cellLength(StyleConstants.SERVICE_GRID_CELL_LENGTH)
    .maxCount(StyleConstants.SERVICE_GRID_MAX_COUNT)
    .padding({ top: StyleConstants.SERVICE_GRID_PADDING_TOP })
    .height(StyleConstants.SERVICE_GRID_CELL_LENGTH
      * (items.length % StyleConstants.SERVICE_GRID_MAX_COUNT === 0
        ? ~~(items.length / StyleConstants.SERVICE_GRID_MAX_COUNT)
        : (~~(items.length / StyleConstants.SERVICE_GRID_MAX_COUNT) + 1))
      + StyleConstants.SERVICE_GRID_PADDING_TOP)
    .width('100%')
    .backgroundColor(Color.White)
  }
}