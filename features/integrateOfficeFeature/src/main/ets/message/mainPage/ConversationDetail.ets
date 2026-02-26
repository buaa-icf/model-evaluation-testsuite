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

import { HomeConstants } from '../constants/HomeConstants';
import ConversationDetailItem from './views/conversation/ConversationDetailItem';
import { ConversationDetailBottom } from './views/conversation/ConversationDetailBottom';
import { ConversationDetailTopSearch } from './views/conversation/ConversationDetailTopSearch';
import { KeyboardAvoidMode } from '@ohos.arkui.UIContext';
import { window } from '@kit.ArkUI';

@Component
export struct ConversationDetail {
  currentConversationUserName: string = '';
  @State currentFeatureIndex: number = 1;
  @Consume('pageInfos') pageInfos: NavPathStack;

  aboutToAppear(): void {
    let windowStage = AppStorage.get('windowStage') as window.WindowStage;
    try {
      windowStage.getMainWindowSync().getUIContext().setKeyboardAvoidMode(KeyboardAvoidMode.RESIZE);
    } catch (error) {
      console.error('设置键盘避让模式失败:', error);
    }
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Top }) {
        //状态栏颜色
        Row() {
        }
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
        .width('100%')
        .height((AppStorage.get('statusHeight')))
        .backgroundColor(Color.Black);

        Flex({ direction: FlexDirection.Column }) {
          ConversationDetailTopSearch({ currentConversationUserName: this.currentConversationUserName })
            .height(44);
          ConversationDetailItem({
            receivedName: this.currentConversationUserName,
            isReceived: HomeConstants.IS_RECEIVED,
            content: HomeConstants.CONVERSATION_LIST_DOCUMENT[0],
            isDocumentMsg: HomeConstants.IS_DOCUMENT_CONVERSATION,
            currentFeatureIndex: $currentFeatureIndex
          }).margin({ top: '12vp' });
          ConversationDetailItem({
            receivedName: this.currentConversationUserName,
            isReceived: HomeConstants.IS_RECEIVED,
            content: HomeConstants.CONVERSATION_LIST_DOCUMENT[1],
            currentFeatureIndex: $currentFeatureIndex
          });
          ConversationDetailItem({
            receivedName: this.currentConversationUserName,
            isReceived: !HomeConstants.IS_RECEIVED,
            content: HomeConstants.CONVERSATION_LIST_DOCUMENT[2],
            currentFeatureIndex: $currentFeatureIndex
          });
          Blank();
          ConversationDetailBottom();
        }
        .height('100%')
        .width('100%')
        .backgroundColor('#F6F6F6');
      };
    }
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      try {
        this.currentConversationUserName = (ctx?.pathInfo?.param as string);
      } catch (e) {
      }
    });
  }
}