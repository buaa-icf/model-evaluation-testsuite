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
import { CommonConstants } from "../../../common/constants/CommonConstants"
import { RouteMap } from "../../../common/constants/RouteMap"


@Component
export struct Shoot {
  @Consume('pageRouter') pageRouter: NavPathStack

  build() {
    Row() {
      Image($r('app.media.camera'))
        .width(30)
        .objectFit(ImageFit.Cover)
        .margin({ right: 18 })
      Text('拍摄照片')
        .fontWeight(CommonConstants.COMMON_FONTWEIGHT)
        .fontSize(CommonConstants.COMMON_FONTSIZE)
        .fontColor(Color.White)
    }
    .height(CommonConstants.SHOOT_BUTTON_HEIGHT)
    .width(CommonConstants.FULL_WIDTH)
    .borderRadius(CommonConstants.BUTTON_BORDER_RADIUS)
    .linearGradient({ colors: [['#467de7', 0], ['#0e5bf6', 1.0]] })
    .justifyContent(FlexAlign.Center)
    .alignItems(VerticalAlign.Center)
    .onClick(() => {
      this.pageRouter.pushPathByName(RouteMap.SHOOT_PAGE, '')
    })
  }
}