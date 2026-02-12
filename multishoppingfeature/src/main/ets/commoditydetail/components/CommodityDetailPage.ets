/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License,Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { Commodity } from '../../common/viewmodel/CommodityModel';
import { CommodityDetail } from './CommodityDetail';

@Builder
export function CommodityDetailPageBuilder() {
  CommodityDetailPage();
}

@Component
export struct CommodityDetailPage {
  @State commodityId: string = '';
  @Consume('pageInfo') pageInfos: NavPathStack;

  aboutToAppear() {
    this.commodityId = String(this.pageInfos.getParamByIndex(this.pageInfos.getAllPathName().length - 1)).toString();

  }

  build() {
    NavDestination() {
      Row() {
        CommodityDetail({
          commodityId: this.commodityId
        });
      }
      .backgroundColor($r('app.color.page_background'));

    }
    .hideTitleBar(true);
  }
}