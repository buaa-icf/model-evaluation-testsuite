/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import BusinessConstants from '../common/BusinessConstants';

@Component
export struct SectionTitle {
  @State title: string = '详情页';
  @Prop bgColorValue: Resource | Color | string = Color.White;
  @Prop navColorValue: Resource | Color | string = '#33333';
  @Prop componentHeight: number | Resource = 40;
  @Prop hasArrow: boolean = true;
  @Prop hasTip: boolean = false;
  @Prop tipWord: string = '描述';
  onClickItem = () => {
  };

  build() {
    Row() {
      Row() {
        Text(this.title)
          .textAlign(TextAlign.Center)
          .fontColor(this.navColorValue);

        if (this.hasArrow) {
          Image($r('app.media.arrow'))
            .width(16)
            .height(16)
            .fillColor('#999999')

            .margin({
              left: 5
            });
        }
      }
      .onClick(() => {
        if (this.onClickItem !== undefined) {
          this.onClickItem();
        }
      });

      if (this.hasTip) {
        Text(this.tipWord)
          .textAlign(TextAlign.Center)
          .fontColor('#999999')
          .fontSize(12);
      }
    }
    .backgroundColor(this.bgColorValue)
    .width(BusinessConstants.FULL_WIDTH)
    .justifyContent(FlexAlign.SpaceBetween)
    .height(this.componentHeight)
    .padding(10);
  }
}