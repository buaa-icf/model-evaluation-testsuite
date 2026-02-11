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

import { Function, functionInfo } from '../model/FunctionModel';

@Component
export struct FunctionGrid {

  build() {
    Column() {
      Grid() {
        ForEach(Function.getFunctionGrid(), (item:functionInfo, index?: number) => {
          GridItem() {
            Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center  }) {
              Image(item.icon)
                .width('20vp')
                .height('20vp')
              Text(item.title)
                .fontSize('12fp')
                .fontColor(Color.Black)
                .margin({top: '2vp'})
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
            }
          }
        })
      }
      .rowsTemplate('1fr 1fr 1fr')
      .columnsTemplate('1fr 1fr 1fr 1fr')
    }
  }
}