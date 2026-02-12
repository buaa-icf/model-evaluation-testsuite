/*
 *   Copyright (c) 2025 Huawei Device Co., Ltd.
 *   Licensed under the Apache License, Version 2.0 (the "License");
 *   you may not use this file except in compliance with the License.
 *   You may obtain a copy of the License at
 *
 *       http://www.apache.org/licenses/LICENSE-2.0
 *
 *   Unless required by applicable law or agreed to in writing, software
 *   distributed under the License is distributed on an "AS IS" BASIS,
 *   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *   See the License for the specific language governing permissions and
 *   limitations under the License.
 */

import { CommonConstants } from '../constants/CommonConstants';

export interface NavData {
  image?: ResourceStr
  title: string
  secondTitle?: string
}

@Component
export struct NavItemComp {
  @Prop navItem: NavData
  @Prop isLine: boolean;
  @Prop isArrowForward: boolean;
  clickHandel: Function = () => {
  }

  @Builder
  doNothingBuilder() {
  };

  // 使用自定义组件的自定义构建函数初始化@BuilderParam
  @BuilderParam customBuilderParam: () => void = this.doNothingBuilder;

  build() {
    Column() {
      Row({ space: CommonConstants.PADDING }) {
        Row() {
          if (this.navItem.image) {
            Image(this.navItem.image)
              .width(20)
          }
        }

        Column({ space: CommonConstants.PADDING / 2 }) {
          Text(this.navItem.title)
          if (this.navItem.secondTitle) {
            Text(this.navItem.secondTitle)
              .fontSize(CommonConstants.FONT_SIZE_12)
              .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
              .fontWeight(CommonConstants.FONT_WEIGHT_FIVE)
          }
        }.alignItems(HorizontalAlign.Start)

        Blank()
        this.customBuilderParam()
        if (this.isArrowForward) {
          Image($r('app.media.arrow_forward'))
            .width(CommonConstants.ICON_SIZE_14)
            .fillColor(CommonConstants.MAIN_COLOR_LIGHT)
        }
      }
      .width(CommonConstants.FULL_WIDTH)
      .padding(CommonConstants.PADDING)

      if (this.isLine) {
        Divider().color(CommonConstants.MAIN_COLOR_LIGHT)
      }
    }
    .borderRadius(CommonConstants.FILLET)
    .backgroundColor(CommonConstants.WHITE_COLOR)
    .onClick(() => {
      this.clickHandel();
    })
  }
}

