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

import { ConversationDataInterface, conversationListData } from '../viewModel/ConversationViewModel';
import { ConversationItem } from './views/conversation/ConversationItem';
import LazyDataSource from '../../business/viewModel/LazyDataSource';
import { PageSearch } from '../../mine/components/PageSearch';

@Component
export struct ConversationPage {
  @State private currentIndex: number = 0;
  currentConversationUserName: string = '';
  @Consume('pageInfos') pageInfos: NavPathStack;
  conversationListDataSource: LazyDataSource<ConversationDataInterface> = new LazyDataSource();

  aboutToAppear(): void {
    this.conversationListDataSource.pushArrayData(conversationListData);
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column }) {
        PageSearch();

        List() {
          LazyForEach(this.conversationListDataSource, (item: ConversationDataInterface, index: number) => {
            ListItem() {
              ConversationItem(item)
                .onClick(() => {
                  this.currentConversationUserName = item.name;
                  this.currentIndex = index;
                  this.pageInfos.pushPathByName('ConversationDetail', this.currentConversationUserName);
                })
                .backgroundColor(this.currentIndex === index ? '#33D8D8D8' : Color.White);

            }
            .height('11%');

          }, (item: ConversationDataInterface, index: number) => index + JSON.stringify(item));
        }
        .backgroundColor(Color.White)
        .width('100%')
        .height('100%');
      }
      .height('100%')
      .width('100%');
    }
    .hideTitleBar(true);
  }
}



