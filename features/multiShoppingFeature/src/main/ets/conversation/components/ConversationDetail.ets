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

import { StyleConstants, BreakpointConstants, BreakPointType, AlbumService } from '../../common';
import { ConversationDetailBottom } from './ConversationDetailBottom';
import ConversationDetailItem from './ConversationDetailItem';
import { ConversationDetailTopSearch } from './ConversationDetailTopSearch';
import { HomeConstants } from '../constant/HomeConstants';
import { deviceInfo } from '@kit.BasicServicesKit';
import {
  MessageDataInterface, MessageData1, MessageData2
} from '../viewmodel/ConversationViewModel';
import { window } from '@kit.ArkUI';
import { inputMethod } from '@kit.IMEKit';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { ImageViewerComponent } from 'image_operation';
import { ButtonWithWaterRipples } from './ButtonWithWaterRipples';

@Builder
export function ConversationDetailBuilder() {
  ConversationDetail();
}

@Component
export struct ConversationDetail {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_SM;
  @Prop currentFeatureIndex: number;
  @Consume('cvsPathInfo') cvsPathInfo: NavPathStack;
  @Consume('pageInfo') pageInfo: NavPathStack;
  @State messageInfo: MessageDataInterface[] = [];
  @State currentConversationUserName: string = '';
  @State isAddDlgOpen: boolean = false;
  @State keyBoardHeight: number = 0;
  @State imageList: ResourceStr[] = [];
  @State selectIdx: number = 0;
  @State isClickImg: boolean = false;
  @Provide('flagUpOpacity') flagUpOpacity: number = HomeConstants.OPACITY_FALSE;
  @State columnX: number = HomeConstants.COLUMN_WIDTH; // Column宽度
  @Provide('yMax') yMax: number = HomeConstants.OPACITY_FALSE; // Column高度最大值
  @Provide('yMin') yMin: number = HomeConstants.OPACITY_FALSE; // Column高度最小值
  @Provide('waterRipplesBg') waterRipplesBg: Resource = $r('app.string.voice_record_water_ripples_bg');
  // 取消识别背景色
  @Provide('backgroundCancel') backgroundCancel: Color = Color.Gray;
  // 取消识别字体颜色
  @Provide('fontColorCancel') fontColorCancel: Color = Color.White;
  // 识别文字背景色
  @Provide('backgroundWord') backgroundWord: Color = Color.Gray;
  // 识别文字字体颜色
  @Provide('fontColorWord') fontColorWord: Color = Color.White;
  // 松开发送背景色
  @Provide('backgroundVoice') backgroundVoice: Color = Color.White;
  // 松开发送字体颜色
  @Provide('fontColorVoice') fontColorVoice: Color = Color.Black;
  textSize: Resource = $r('app.integer.voice_record_verify_text_font_size');
  // 当前模式
  @Provide('mode') mode: number = HomeConstants.VOICE;

  aboutToAppear(): void {
    if (this.currentBreakpoint === BreakpointConstants.BREAKPOINT_SM) {
      this.currentConversationUserName = String(this.pageInfo.getParamByIndex(0));
    } else {
      this.currentConversationUserName = String(this.cvsPathInfo.getParamByIndex(0));
    }
    this.messageInfo = this.currentConversationUserName === '华为官方旗舰店' ? MessageData1 : MessageData2;

    window.getLastWindow(this.getUIContext().getHostContext()).then((data => {
      data.on('keyboardHeightChange', (data) => {
        this.keyBoardHeight = this.getUIContext().px2vp(data);
        if (this.keyBoardHeight > 0) {
          this.isAddDlgOpen = false;
        }
      });
    }));
  }

  aboutToDisappear(): void {
    window.getLastWindow(this.getUIContext().getHostContext()).then((data => {
      data.off('keyboardHeightChange');
    }));
  }

  build() {
    NavDestination() {
      Stack() {
        Flex({ direction: FlexDirection.Column }) {
          ConversationDetailTopSearch({ currentConversationUserName: $currentConversationUserName, })
            .height(new BreakPointType({
              sm: '11%',
              md: '11%',
              lg: '10%'
            }).getValue(this.currentBreakpoint))
            .expandSafeArea([SafeAreaType.KEYBOARD], [SafeAreaEdge.BOTTOM]);
          Scroll() {
            Column() {
              ForEach(this.messageInfo, (item: MessageDataInterface) => {
                ConversationDetailItem({
                  receivedName: item.name,
                  isReceived: item.isReceive,
                  content: item.msg as string,
                  type: item.type,
                  onPreviewImg: this.onPreviewImg.bind(this)
                });
              });
            };
          }.expandSafeArea([SafeAreaType.KEYBOARD], [SafeAreaEdge.BOTTOM]); // 设置聊天内容不避让软键盘 不被顶起
          Blank();
          ConversationDetailBottom({ onSend: this.onSend.bind(this), onOpenAddDlg: this.onOpenAddDlg.bind(this) });

          Column() {
            Divider();
            Row() {
              Image($r('app.media.ic_send_image'))
                .height(38)
                .width(38);
            }
            .margin({ top: 10, left: 20 })
            .padding({ left: 6 })
            .borderRadius(10)
            .backgroundColor(Color.White)
            .width(50)
            .height(50)
            .onClick(() => {
              AlbumService.selectPicture((result: photoAccessHelper.PhotoSelectResult) => {
                this.onSend(result.photoUris[0], 1);
                this.isAddDlgOpen = false;
                this.imageList.push(result.photoUris[0]);
              });
            });

            Text('照片')
              .fontSize($r('app.float.font_size_twelve'))
              .margin({ top: 5, left: 32 })
              .fontColor($r('app.color.font_color_black_two'));
          }
          .alignItems(HorizontalAlign.Start)
          .height(100)
          .width('100%')
          .visibility(this.isAddDlgOpen ? Visibility.Visible : Visibility.None);
        }
        .height(StyleConstants.FULL_HEIGHT)
        .width(StyleConstants.FULL_WIDTH)
        .backgroundColor($r('app.color.background_color_grey'))
        .padding({
          bottom: deviceInfo.deviceType !== StyleConstants.DEVICE_2IN1 ?
            $r('app.float.tab_content_pb') : $r('app.float.zero'), top: AppStorage.get<string>('topAvoid') || 0
        });

        if (this.isClickImg) {
          ImageViewerComponent({
            imageList: this.imageList,
            active: this.selectIdx,
            closePreviewFn: () => {
              this.isClickImg = false;
            }
          });
        }

        if (this.flagUpOpacity === 1) {
          Column() {
            Row() {
              ButtonWithWaterRipples({
                columnX: this.columnX,
                yMax: this.yMax,
                yMin: this.yMin,
                waterRipplesBg: this.waterRipplesBg,
                mode: this.mode
              });
            }
            .justifyContent(FlexAlign.Center)
            .width($r('app.string.voice_record_dynamic_effect_width_full'))
            .height($r('app.string.voice_record_water_height'))
            .margin({ bottom: $r('app.integer.voice_record_dynamic_effect_margin') });

            Row() {
              Column() {
                if (this.mode === HomeConstants.CANCEL) {
                  Text($r('app.string.voice_record_cancel_send'))
                    .fontSize($r('app.integer.voice_record_dynamic_effect_font_size_text'))
                    .fontColor(Color.White)
                    .textAlign(TextAlign.Center)
                    .margin({ bottom: $r('app.integer.voice_record_message_margin') });
                }
                Text('X')
                  .fontSize($r('app.integer.voice_record_font_size_mode'))
                  .fontColor(this.fontColorCancel)
                  .textAlign(TextAlign.Center)
                  .height(this.textSize)
                  .width(this.textSize)
                  .backgroundColor(this.backgroundCancel)
                  .borderRadius($r('app.string.voice_record_border_radius_percent'));
              }.width($r('app.string.voice_record_height_mode')).justifyContent(FlexAlign.Center);

              Column() {
                if (this.mode === HomeConstants.TEXT) {
                  Text($r('app.string.voice_record_translate_word'))
                    .fontSize($r('app.integer.voice_record_dynamic_effect_font_size_text'))
                    .fontColor(Color.White)
                    .textAlign(TextAlign.Center)
                    .margin({ bottom: $r('app.integer.voice_record_message_margin') });
                }
                Text($r('app.string.voice_record_word'))
                  .fontSize($r('app.integer.voice_record_font_size_mode'))
                  .fontColor(this.fontColorWord)
                  .textAlign(TextAlign.Center)
                  .height(this.textSize)
                  .width(this.textSize)
                  .backgroundColor(this.backgroundWord)
                  .borderRadius($r('app.string.voice_record_border_radius_percent'));
              }.width($r('app.string.voice_record_height_mode')).justifyContent(FlexAlign.Center);
            }
            .justifyContent(FlexAlign.SpaceAround)
            .width($r('app.string.voice_record_dynamic_effect_width_full'))
            .height($r('app.string.voice_record_mode_height'))
            .margin({ bottom: $r('app.integer.voice_record_dynamic_effect_margin') });

            Row() {
              Text($r('app.string.voice_record_dynamic_effect_send_message'))
                .fontSize($r('app.integer.voice_record_dynamic_effect_font_size_text'))
                .fontColor(this.fontColorVoice);
            }
            .justifyContent(FlexAlign.Center)
            .height(HomeConstants.HEIGHT_ST)
            .width($r('app.string.voice_record_dynamic_effect_width_full'))
            .borderRadius($r('app.integer.voice_record_dynamic_effect_radius_row'))
            .backgroundColor(this.backgroundVoice);
          }
          .justifyContent(FlexAlign.End)
          .backgroundColor($r('app.string.voice_record_dynamic_effect_color_stack'))
          .width($r('app.string.voice_record_dynamic_effect_width_full'))
          .height($r('app.string.voice_record_dynamic_effect_height_full'));
        }
      };
    }
    .hideTitleBar(true);
  }

  onPreviewImg(msg: string) {
    this.isClickImg = true;
    this.selectIdx = this.imageList.indexOf(msg);
  }

  onSend(text: string, type?: number) {
    this.messageInfo.push({
      name: this.currentConversationUserName === '华为官方旗舰店' ? $r('app.string.hwOfficial') :
        $r('app.string.customerService'),
      msg: text,
      isReceive: false,
      type: type
    });
  }

  receiveMessage() {
    this.messageInfo.push({
      name: this.currentConversationUserName === '华为官方旗舰店' ? $r('app.string.hwOfficial') :
        $r('app.string.customerService'),
      msg: this.getUIContext().getHostContext()?.resourceManager.getStringByNameSync('您好，智能客服助手为您服务！')!,
      isReceive: true
    });
  }

  onOpenAddDlg() {
    this.isAddDlgOpen = true;
    if (this.keyBoardHeight > 0) {
      try {
        const inputMethodController = inputMethod.getController();
        inputMethodController.stopInputSession().catch((error: BusinessError) => {
          console.error('Failed to stop input session:', error);
        });
      } catch (error) {
        console.error('Error while getting input method controller:', error);
      }

    }
  }
}
