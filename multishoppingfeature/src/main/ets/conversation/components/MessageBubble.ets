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
import { ConversationListData } from '../viewmodel/ConversationViewModel';
import { AVPlayer } from '../viewmodel/AVPlayer';

@Component
export struct MessageBubble {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_SM;
  @Link receivedName: Resource;
  private isReceived: boolean = !HomeConstants.IS_RECEIVED;
  private content: string = '';
  private type?: number;
  avatar1: Resource = $r('app.media.avatar1');
  avatar2: Resource = $r('app.media.avatar7');
  private onPreviewImg = (content: string) => {
  };
  avPlayer = new AVPlayer();

  build() {
    Column() {
      Flex({ justifyContent: this.isReceived ? FlexAlign.Start : FlexAlign.End, direction: FlexDirection.Row }) {
        if (this.isReceived) {
          Image(ConversationListData.find((item) => item.name === this.receivedName)?.icon || this.avatar1)
            .width($r('app.float.avatar_image_size'))
            .height($r('app.float.avatar_image_size'))
            .flexShrink(StyleConstants.FLEX_SHRINK_ZERO);
        }
        Column() {
          Stack({ alignContent: this.isReceived ? Alignment.TopStart : Alignment.TopEnd }) {
            Path()
              .commands('M-10 1 L0 18 L32 1 Z')
              .fillOpacity(HomeConstants.CONVERSATION_DETAIL_FILL_OPACITY)
              .stroke(Color.White)
              .strokeWidth(HomeConstants.CONVERSATION_DETAIL_STROKE_WIDTH)
              .fill(Color.White)
              .visibility(this.isReceived ? Visibility.Visible : Visibility.None);
            Path()
              .commands('M23 1 L0 28 L-10 1 Z')
              .fillOpacity(HomeConstants.CONVERSATION_DETAIL_FILL_OPACITY)
              .stroke(Color.White)
              .strokeWidth(HomeConstants.CONVERSATION_DETAIL_STROKE_WIDTH)
              .fill(Color.White)
              .visibility(this.isReceived ? Visibility.None : Visibility.Visible)
              .zIndex(HomeConstants.CONTACTS_DETAIL_AVATAR_Z_INDEX)
              .margin({ right: $r('app.float.conversation_detail_path_right') });
            Column() {
              this.MessageContent();
            }
            .padding({
              left: $r('app.float.path_column_left'),
              right: $r('app.float.path_column_right'),
              top: $r('app.float.path_column_top'),
              bottom: $r('app.float.path_column_bottom')
            })
            .backgroundColor(Color.White)
            .borderRadius(HomeConstants.PATH_BORDER_RADIUS)
            .onClick(() => {
              this.onPreviewImg(this.content);
            });
          }
          .padding({
            top: $r('app.float.path_top'),
            left: $r('app.float.path_left'),
            right: $r('app.float.path_right'),
            bottom: $r('app.float.path_bottom')
          })
          .width(StyleConstants.FULL_WIDTH);
        }
        .width(StyleConstants.FULL_WIDTH);

        if (!this.isReceived) {
          Image(this.avatar2)
            .width($r('app.float.icon_width'))
            .height($r('app.float.icon_height'))
            .flexShrink(StyleConstants.FLEX_SHRINK_ZERO);
        }
      };
    }
    .margin({ left: $r('app.float.message_bubble_left'), right: $r('app.float.message_bubble_right') });
  }

  @Builder
  MessageContent() {
    if (this.type === HomeConstants.CONTENT_TYPE_WORD) {
      Text(this.content)
        .fontSize(StyleConstants.FONT_SIZE_TWELVE)
        .fontFamily(StyleConstants.FONT_FAMILY_NORMAL)
        .fontWeight(StyleConstants.FONT_WEIGHT_FOUR)
        .lineHeight($r('app.float.conversation_default_text_line'))
        .fontColor($r('app.color.conversation_default_text_color'))
        .copyOption(CopyOptions.LocalDevice);
    } else if (this.type === HomeConstants.CONTENT_TYPE_IMAGE) {
      Image(this.content)
        .width(64)
        .height(100);
    } else if (this.type === HomeConstants.CONTENT_TYPE_VOICE) {
      Row() {
        Image($r('app.media.ic_public_voice'))
          .width($r('app.integer.voice_record_dynamic_effect_width_image'))
          .height($r('app.integer.voice_record_dynamic_effect_height_image'));
        Text(this.content)
          .fontSize($r('app.integer.voice_record_dynamic_effect_font_size_text'))
          .margin($r('app.integer.voice_record_message_margin'));
      }
      .borderRadius(HomeConstants.COLUMN_WIDTH)
      .justifyContent(FlexAlign.End)
      .width(Number(this.content) * HomeConstants.COLUMN_WIDTH + HomeConstants.HEIGHT_MIN)
      .backgroundColor($r('app.color.voice_record_dynamic_effect_color_message'))
      .margin({ top: $r('app.integer.voice_record_dynamic_effect_margin_top') })
      .padding({
        left: $r('app.integer.voice_record_dynamic_effect_margin'),
        right: $r('app.integer.voice_record_dynamic_effect_margin')
      })
      .onClick(() => {
        this.avPlayer.avPlayerUrlDemo(this.getUIContext());
      });
    } else {
      Blank();
    }
  }
}