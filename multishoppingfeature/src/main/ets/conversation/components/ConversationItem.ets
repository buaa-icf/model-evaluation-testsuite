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

@Component
export struct ConversationItem {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_SM;
  private name?: Resource;
  private msg?: Resource;
  private time?: ResourceStr;
  private icon?: Resource;

  build() {
    Flex({ alignItems: ItemAlign.Center, justifyContent: FlexAlign.SpaceBetween }) {
      Column() {
        Image(this.icon)
          .height($r('app.float.avatar_image_size'))
          .width($r('app.float.avatar_image_size'));
      }
      .width($r('app.float.avatar_image_size'))
      .margin({ left: $r('app.float.icon_margin_two'), right: $r('app.float.icon_margin_one') });

      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center }) {
        Text(this.name)
          .fontSize(StyleConstants.FONT_SIZE_SIXTEEN)
          .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
          .lineHeight($r('app.float.text_line_height_two'))
          .fontFamily(StyleConstants.FONT_FAMILY_MEDIUM);
        Text(this.msg)
          .maxLines(HomeConstants.CONVERSATION_DETAIL_MAX_LINE)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .fontSize(StyleConstants.FONT_SIZE_FOURTEEN)
          .fontWeight(StyleConstants.FONT_WEIGHT_FOUR)
          .lineHeight($r('app.float.text_line_height_one'))
          .fontFamily(StyleConstants.FONT_FAMILY_NORMAL)
          .fontColor(Color.Grey)
          .width(StyleConstants.FULL_WIDTH);
      }
      .flexShrink(StyleConstants.FLEX_SHRINK_ONE)
      .margin({ left: $r('app.float.icon_margin_one') });

      Blank();
      Column() {
        Text(this.time)
          .fontWeight(StyleConstants.FONT_WEIGHT_FOUR)
          .fontSize(StyleConstants.FONT_SIZE_TEN)
          .fontColor(Color.Grey)
          .fontFamily(StyleConstants.FONT_FAMILY_NORMAL)
          .width($r('app.float.conversation_list_time_width'));
      }
      .flexBasis(HomeConstants.FLEX_BASIS_AUTO)
      .margin({ left: $r('app.float.icon_margin_two'), right: $r('app.float.icon_margin_one') });
    }
    .width(StyleConstants.FULL_WIDTH)
    .padding($r('app.float.conversation_list_time_padding'));
  }
}