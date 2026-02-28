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

import { ILocalData } from '../viewmodel/LocalDataModel';
import { CommonDataSource } from '../utils/CommonDataSource';

@Component
export struct LocalList {
  private localList = new CommonDataSource<ILocalData>([]);

  aboutToAppear(): void {
    for (let index = 0; index < 6; index++) {
      this.localList.pushData({} as ILocalData);
    }
  }

  @Builder
  LocalListItem() {
    Image($r('app.media.ic_advertising_bg')).width('180vp').height('140vp')
      .margin({ bottom: '6vp' })
  }

  build() {
    Grid() {
      LazyForEach(this.localList, (item: ILocalData) => {
        GridItem() {
          this.LocalListItem()
        }
      }, (item: ILocalData) => JSON.stringify(item))
    }
    .columnsTemplate('1fr 1fr')
    .width('100%')
    .margin({ top: '12vp' })
  }
}