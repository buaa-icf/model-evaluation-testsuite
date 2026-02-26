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

import { CardRecognition, CardType, CardSide, CardRecognitionResult } from '@kit.VisionKit';

class Info {
  id: string = '';
  name: string = '';

  constructor(id: string, name: string) {
    this.id = id;
    this.name = name;
  }
}

@Component
export struct CredentialsPage {
  @Consume('topRectHeight') topRectHeight: string;
  cardId: string | undefined = '';
  cardName: string | undefined = '';
  pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Column() {
        if (canIUse("SystemCapability.AI.Component.CardRecognition")) {
          CardRecognition({
            // 此处选择身份证类型作为示例 AUTO为自动识别
            supportType: CardType.CARD_ID,
            cardSide: CardSide.FRONT,
            callback: ((params: CardRecognitionResult) => {
              if (params.code === 200) {
                let front = params.cardInfo?.front;
                this.cardId = front?.idNumber;
                this.cardName = front?.name;
                this.pathStack.popToName('AuthenticationPage', new Info(this.cardId, this.cardName));
              }
            })
          }).onDisAppear(() => {
          });
        } else {
          Column() {
            Text('当前设备不支持证件识别功能')
              .fontSize(16)
              .fontColor(Color.Grey)
              .margin({ bottom: 20 });
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center);
        }
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center);
    }.title('扫描证件')
    .padding({ top: this.topRectHeight })
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    });
  }
}