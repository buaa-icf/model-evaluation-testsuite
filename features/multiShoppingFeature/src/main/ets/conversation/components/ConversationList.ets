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

import { ConversationDataInterface, ConversationListData } from '../viewmodel/ConversationViewModel';
import { ConversationItem } from './ConversationItem';
import { HomeTopSearch } from './HomeTopSearch';
import { HomeConstants } from '../constant/HomeConstants';
import { deviceInfo } from '@kit.BasicServicesKit';
import { BreakPointType } from '../../common/utils/BreakpointSystem';
import { StyleConstants } from '../../common/constants/StyleConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';

@Component
export struct ConversationList {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_SM;
  @State private currentIndex: number = 0;
  @Consume('pageInfo') pageInfo: NavPathStack;
  @State conversations: ConversationDataInterface[] = ConversationListData;
  @Consume('cvsPathInfo') cvsPathInfo: NavPathStack;

  build() {
    if (this.currentBreakpoint === BreakpointConstants.BREAKPOINT_SM) {
      this.ListComponent((name: string) => {
        this.pageInfo.pushPath({ name: 'ConversationDetail', param: name });
      });
    } else {
      Navigation(this.cvsPathInfo) {
        this.ListComponent((name: string) => {
          if (this.cvsPathInfo.size()) {
            this.cvsPathInfo.clear();
          }
          this.cvsPathInfo.pushPath({ name: 'ConversationDetail', param: name });
        });
      }
      .hideTitleBar(true)
      .mode(NavigationMode.Auto)
      .navBarWidth(new BreakPointType({
        sm: '100%',
        md: '50%',
        lg: '40%'
      }).getValue(this.currentBreakpoint));
    }
  }

  @Builder
  ListComponent(callBack: Function) {
    Flex({ direction: FlexDirection.Column }) {
      HomeTopSearch({ title: HomeConstants.CONVERSATION_TITLE })
        .height(new BreakPointType({
          sm: '11%',
          md: '11%',
          lg: '10%'
        }).getValue(this.currentBreakpoint));
      List() {
        ForEach(this.conversations, (item: ConversationDataInterface, index: number) => {
          ListItem() {
            ConversationItem(item)
              .onClick(() => {
                const name = this.getUIContext().getHostContext()?.resourceManager.getStringSync(item.name.id);
                callBack(name);
                this.currentIndex = index;
              })
              .backgroundColor(this.currentIndex === index ? $r('app.color.conversation_clicked_bg_color') :
                Color.White);
          }
          .height(new BreakPointType({
            sm: '11%',
            md: '11%',
            lg: '10%'
          }).getValue(this.currentBreakpoint))
          .swipeAction({ end: this.ItemDelete(item) });

        }, (item: ConversationDataInterface, index: number) => index + JSON.stringify(item));
      }
      .padding({
        bottom: deviceInfo.deviceType !== StyleConstants.DEVICE_2IN1 &&
          this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
          $r('app.float.tab_content_pb') : $r('app.float.zero')
      })
      .width(StyleConstants.FULL_WIDTH)
      .height(StyleConstants.FULL_HEIGHT);
    }
    .padding({ top: AppStorage.get<string>('topAvoid') || 0 })
    .height(StyleConstants.FULL_HEIGHT)
    .width(StyleConstants.FULL_WIDTH);
  }

  @Builder
  ItemDelete(data: ConversationDataInterface) {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Center,
      alignItems: ItemAlign.End
    }) {
      Column() {
        Text($r('app.string.delete'))
          .fontSize($r('app.float.small_font_size'))
          .fontColor(Color.White);
      }
      .padding({ right: $r('app.float.vp_twenty') });
    }
    .onClick(() => {
      if (this.conversations.indexOf(data) > -1) {
        this.conversations.splice(this.conversations.indexOf(data), 1);
      }
    })
    .width(80)
    .backgroundColor($r('app.color.focus_color'))
    .margin({ left: -24 });
  }
}