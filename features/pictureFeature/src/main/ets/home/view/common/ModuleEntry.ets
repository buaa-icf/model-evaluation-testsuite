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

import { ModuleEntryItem, RouterParams } from '../../viewmodel/ModuleEntryItem'
import { moduleEntryData } from '../../mock/ModuleEntryData'
import { selectImages } from 'image_operation'
import { CommonConstants } from '../../../common/constants/CommonConstants'

@Component
export struct ModuleEntry {
  private entryArr: ModuleEntryItem[] = []
  @Consume('pageRouter') pageRouter: NavPathStack

  aboutToAppear(): void {
    this.entryArr = moduleEntryData
  }

  build() {
    Flex({ justifyContent: FlexAlign.SpaceAround }) {
      ForEach(this.entryArr, (item: ModuleEntryItem) => {
        Column() {
          Image(item.icon)
            .width(20)
            .objectFit(ImageFit.Cover)
            .margin({ bottom: 10 })
          Text(item.name)
            .fontSize(CommonConstants.SMALL_FONTSIZE)
            .fontWeight(500)
            .fontColor(Color.Black)
        }
        .alignItems(HorizontalAlign.Center)
        .height(50)
        .width('23%')
        .onClick(() => {
          this.handleJump(item)
        })
      })
    }
    .width(CommonConstants.FULL_WIDTH)
  }

  async handleJump(item: ModuleEntryItem) {
    let uri: string[] = []
    if (item.needSelectImg) {
      uri = await selectImages(item.selectImgNum)
      if (uri && uri.length >= item.selectImgNum) {
        this.pageRouter.pushPath({
          name: item.routePath,
          param: {
            imageUri: item.selectImgNum > 1 ? uri : uri[0],
            from: item.id
          } as RouterParams
        })
      }
    } else {
      this.pageRouter.pushPathByName(item.routePath, '')
    }
  }
}