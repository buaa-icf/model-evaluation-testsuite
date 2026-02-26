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

import { router } from '@kit.ArkUI';

@Preview
@Entry
@Component
struct SecurityCenter {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    Column() {
      this.title()
    }
    .padding({ top: (this.topRectHeight) })
  }

  @Builder
  title() {
    RelativeContainer() {
      Image($r('app.media.ic_public_arrow_left_filled')).width(40).alignRules({
        left: { 'anchor': 'titleContainer', align: HorizontalAlign.Start },
        top: { 'anchor': 'titleContainer', align: VerticalAlign.Center },
      }).id('backIcon').onClick(() => {
        router.back();
      })
      Text($r('app.string.forgot_password')).fontSize(30).fontColor($r('sys.color.white')).alignSelf(ItemAlign.Center).alignRules({
        middle: { anchor: '__container__', align: HorizontalAlign.Center },
      })
    }
    .id('titleContainer')
    .width('100%')
    .height(60)
    .padding({ top: 10 })
    .backgroundColor('#ffe9af3f')
  }
}