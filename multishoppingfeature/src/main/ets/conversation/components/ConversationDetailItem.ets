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

import { HomeConstants } from '../constant/HomeConstants';
import { MessageBubble } from './MessageBubble';

@Component
export default struct ConversationDetailItem {
  @Prop receivedName: Resource;
  private isReceived: boolean = !HomeConstants.IS_RECEIVED;
  private content: string = '';
  private type?: number = HomeConstants.CONTENT_TYPE_WORD;
  private onPreviewImg = (msg: string) => {
  };

  build() {
    Flex({ justifyContent: FlexAlign.End, alignItems: ItemAlign.End }) {
      MessageBubble({
        receivedName: $receivedName,
        isReceived: this.isReceived,
        content: this.content,
        type: this.type,
        onPreviewImg: this.onPreviewImg
      });
    };
  }
}