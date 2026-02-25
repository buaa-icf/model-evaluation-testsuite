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

import { CommonConstants as Const } from '../../common/components/CommonConstants';
import { MyselfInfo } from '../view/MyselfInfo';

@Component
export struct MyselfPage {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column() {
        MyselfInfo();
      }
      .width(Const.THOUSANDTH_1000)
      .justifyContent(FlexAlign.Center)
      .height(Const.FULL_HEIGHT)
      .backgroundColor($r('app.color.mineBgColor'));
    }
    .padding({ top: this.topRectHeight })
    .title('隐私政策');
  }
}