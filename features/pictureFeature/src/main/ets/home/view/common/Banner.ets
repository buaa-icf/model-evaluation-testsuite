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

import { BannerItem } from '../../viewmodel/BannerItem'
import { bannerData } from '../../mock/BannerData'
import { CommonConstants } from '../../../common/constants/CommonConstants'

@Component
export struct Banner {
  private imageArr: Array<BannerItem> = []

  @Builder
  overlayBuilder() {
    Row()
      .height(CommonConstants.FULL_HEIGHT)
      .width(CommonConstants.FULL_WIDTH)
      .linearGradient({
        colors: [['#f1f3f5', 0], ['#FFFFFF0D', 0.5], ['#001F5D80', 1]]
      })
      .blendMode(BlendMode.DST_IN, BlendApplyType.OFFSCREEN)
      .hitTestBehavior(HitTestMode.None)
  }

  aboutToAppear(): void {
    this.imageArr = bannerData
  }

  build() {
    Row() {
      Image($r('app.media.home_background'))
    }
    .width(CommonConstants.FULL_WIDTH)
    .height(460)
    .overlay(this.overlayBuilder())
    .blendMode(BlendMode.SRC_OVER, BlendApplyType.OFFSCREEN)
  }
}