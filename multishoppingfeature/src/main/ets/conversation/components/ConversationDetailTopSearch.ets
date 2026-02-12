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

import { StyleConstants } from '../../common/constants/StyleConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';
import { HomeConstants } from '../constant/HomeConstants';
import { StandardIcon } from './StandardIcon';

@Component
export struct ConversationDetailTopSearch {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_SM;
  @Link currentConversationUserName: string;
  @Consume('cvsPathInfo') cvsPathInfo: NavPathStack;
  @Consume('pageInfo') pageInfo: NavPathStack;

  build() {
    Flex({ alignItems: ItemAlign.Center, justifyContent: FlexAlign.SpaceBetween }) {
      StandardIcon({ icon: $r('app.media.ic_public_back') })
        .onClick(() => {
          if (this.currentBreakpoint === BreakpointConstants.BREAKPOINT_SM) {
            this.pageInfo.pop();
          } else {
            this.cvsPathInfo.clear();
            this.cvsPathInfo.pushPath({ name: 'ConversationDetailNone' });
          }
        });
      Text(this.currentConversationUserName || HomeConstants.CONVERSATION_DETAIL_TOP_TITLE)
        .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
        .fontSize(StyleConstants.FONT_SIZE_EIGHTEEN)
        .fontFamily(StyleConstants.FONT_FAMILY_MEDIUM)
        .fontColor($r('app.color.conversation_default_text_color'));
      StandardIcon({ icon: $r('app.media.ic_public_more') });
    }
    .width(StyleConstants.FULL_WIDTH)
    .height(StyleConstants.FULL_HEIGHT)
    .padding({ left: $r('app.float.icon_margin_two'), right: $r('app.float.icon_margin_two') });

  }
}