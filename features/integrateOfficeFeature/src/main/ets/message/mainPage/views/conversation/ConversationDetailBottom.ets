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
import { HomeConstants } from '../../../constants/HomeConstants';
import { StandardIcon } from '../image/StandardIcon';

@Component
export struct ConversationDetailBottom {
  controller: SearchController = new SearchController();
  @State inputValue: string = '';

  build() {
    Flex({ alignItems: ItemAlign.Center }) {
      Column() {
        StandardIcon({ icon: $r('app.media.ic_public_emoji') });
      }
      .flexBasis(HomeConstants.FLEX_BASIS_AUTO)
      .padding({
        right: '24vp',
        left: '24vp'
      });

      Blank();
      Column() {
        TextArea()
          .placeholderColor('#99000000')
          .caretColor('#007DFF')
          .backgroundColor('#F1F3F5')
          .borderRadius(20)
          .flexGrow(1)
          .width(240)
          .padding({ right: '3vp' })
          .backgroundColor(Color.White);
      };

      Column() {
        StandardIcon({ icon: $r('app.media.ic_public_add_norm') });
      }
      .padding({
        right: '24vp',
        left: '24vp'
      });
    }
    // .padding({ bottom: '24vp' })
    .width('100%')
    .height('56vp');

    // .backgroundColor('#F6F6F6')
  }
}