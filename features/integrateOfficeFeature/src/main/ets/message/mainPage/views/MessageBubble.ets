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

import { conversationListData } from '../../viewModel/ConversationViewModel';
import { IntroduceText } from './text/IntroduceText';
import { NormalText } from './text/NormalText';

@Component
export struct MessageBubble {
  receivedName: string = '';
  @Link currentFeatureIndex: number;
  isReceived: boolean = false;
  content: string = '';
  isAppletMsg?: boolean;
  isDocumentMsg?: boolean;
  avatar1: Resource = $r('app.media.avatar1');
  avatar2: Resource = $r('app.media.avatar7');

  build() {
    Column() {
      Flex({ justifyContent: this.isReceived ? FlexAlign.Start : FlexAlign.End, direction: FlexDirection.Row }) {
        if (this.isReceived) {
          Image(conversationListData.find((item) => item.name === this.receivedName)?.icon || this.avatar1)
            .width('40vp')
            .height('40vp')
            .flexShrink(0);
        }
        Column() {
          Stack({ alignContent: this.isReceived ? Alignment.TopStart : Alignment.TopEnd }) {
            Path()
              .commands('M-10 1 L0 18 L32 1 Z')
              .fillOpacity(1)
              .stroke(Color.White)
              .strokeWidth(1)
              .fill(Color.White)
              .visibility(this.isReceived ? Visibility.Visible : Visibility.None);
            Path()
              .commands('M23 1 L0 28 L-10 1 Z')
              .fillOpacity(1)
              .stroke(Color.White)
              .strokeWidth(1)
              .fill(Color.White)
              .visibility(this.isReceived ? Visibility.None : Visibility.Visible)
              .zIndex(2)
              .margin({ right: '-10vp' });
            Column() {
              this.MessageContent();
            }
            .padding({
              left: '12vp',
              right: '12vp',
              top: '10vp',
              bottom: '10vp'
            })
            .backgroundColor(Color.White)
            .borderRadius(8);
          }
          .padding({
            top: '1vp',
            left: '20vp',
            right: '20vp',
            bottom: '22vp'
          })
          .width('100%');
        }
        .width('100%');

        if (!this.isReceived) {
          Image(this.avatar2)
            .width('40vp')
            .height('40vp')
            .flexShrink(0);
        }
      };
    }
    .margin({ left: '15vp', right: '16vp' });
  }

  @Builder
  MessageContent() {
    if (this.isAppletMsg) {
      Column() {
        Row() {
          Image($r('app.media.ic_tea'))
            .height('16vp')
            .width('16vp')
            .margin({ right: '10vp' });
          Text('奶茶')
            .fontSize('12fp')
            .fontColor($r('sys.color.font_primary'))
            .textAlign(TextAlign.Start)
            .fontWeight(400);
        }
        .margin({ bottom: '7vp' });

        Text(this.content)
          .fontSize('12fp')
          .fontColor($r('sys.color.font_primary'))
          .textAlign(TextAlign.Start)
          .fontWeight(400)
          .margin({ bottom: '8vp' })
          .copyOption(CopyOptions.LocalDevice);
        Flex() {
        }
        .height('138vp')
        .width('186vp')
        .backgroundImage($r('app.media.picture_applet_link'))
        .backgroundImageSize({ width: '186vp', height: '138vp' })
        .constraintSize({ maxWidth: '100%' })
        .margin({ bottom: '6vp' });

        Text('应用')
          .fontSize('10fp')
          .fontColor('#8A9097')
          .textAlign(TextAlign.Start)
          .fontWeight(400);
      }
      .alignItems(HorizontalAlign.Start);
    } else if (this.isDocumentMsg) {
      Column() {
        Row() {
          NormalText({ data: this.content })
            .margin({ right: '10vp' })
            .width('132vp');
          Image($r('app.media.ic_PDF'))
            .height('36vp')
            .width('36vp')
            .margin({ right: '11vp' });
        }
        .margin({ bottom: '4vp' });

        IntroduceText({ data: '24KB' })
          .margin({ bottom: '10vp' });
        Divider()
          .color('#E6E6E6')
          .strokeWidth(1).margin({ bottom: '1vp' });
        Row() {
          Image($r('app.media.ic_file'))
            .width('12vp')
            .height('12vp')
            .margin({ right: '6vp' });
          IntroduceText({
            data: '文档'
          })
            .margin({ top: '-2vp' });
        };
      }
      .alignItems(HorizontalAlign.Start)
      .width('180vp')
      .margin({ bottom: '-7vp' });
    } else {
      Text(this.content)
        .fontSize(12)
        .fontWeight(400)
        .lineHeight('21vp')
        .fontColor($r('sys.color.font_primary'))
        .copyOption(CopyOptions.LocalDevice);
    }
  }
}