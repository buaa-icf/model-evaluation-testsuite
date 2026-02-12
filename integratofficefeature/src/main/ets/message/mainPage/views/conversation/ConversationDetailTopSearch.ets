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
export struct ConversationDetailTopSearch {
  currentConversationUserName: string = '';
  @Consume('pageInfos') pageInfos: NavPathStack;

  build() {
    Flex({ alignItems: ItemAlign.Center, justifyContent: FlexAlign.SpaceBetween }) {
      StandardIcon({ icon: $r('app.media.ic_public_arrow_left') })
        .onClick(() => {
          this.pageInfos.clear();
        });
      Text(this.currentConversationUserName || HomeConstants.CONVERSATION_DETAIL_TOP_TITLE)
        .fontWeight(500)
        .fontColor(Color.White)
        .fontSize('18fp');
      StandardIcon({ icon: $r('app.media.ic_public_more') });
    }
    .backgroundColor(Color.Black)
    .width('100%')
    .height('100%')
    .padding({ left: '24vp', right: '24vp' });
  }
}