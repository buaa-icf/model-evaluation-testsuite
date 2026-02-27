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

import { StyleConstants } from '../../common';
import { StandardIcon } from './StandardIcon';
import { HomeConstants } from '../constant/HomeConstants';
import { abilityAccessCtrl } from '@kit.AbilityKit';
import { speechRecognizer } from '@kit.CoreSpeechKit';
import { VoiceComponent } from './VoiceComponent';

const TAG = 'microphoneService';

@Component
export struct ConversationDetailBottom {
  @State text: string = '';
  onSend = (text: string, type: number): void => {
  };
  onOpenAddDlg = () => {
  };
  @State asrEngine: speechRecognizer.SpeechRecognitionEngine | undefined = undefined;
  sessionId: string = '';
  @State show: boolean = false;
  @State voiceText: string = '';
  @State recordVoice: boolean = false;

  build() {
    Flex({ alignItems: ItemAlign.Center }) {
      Column() {
        StandardIcon({ icon: this.recordVoice ? $r('app.media.ic_keyboard') : $r('app.media.ic_public_voice') });
      }
      .flexBasis(HomeConstants.FLEX_BASIS_AUTO)
      .padding({
        right: $r('app.float.conversation_detail_bottom_padding'),
        left: $r('app.float.conversation_detail_bottom_padding'),
      })
      .onClick(() => this.recordVoice = !this.recordVoice);

      // .onClick(async () => {
      //   const getPermissionSuccess = await this.getPermission(getContext(this))
      //   if (getPermissionSuccess) {
      //     this.show = true
      //     this.voiceText = ''
      //   }
      //   if (!this.asrEngine) {
      //     await this.createSREngine()
      //   }
      // })
      // .bindSheet($$this.show, this.myBuilder(), {
      //   height: 300,
      //   backgroundColor: "#f6f6f6",
      //   onWillAppear: () => {console.log("BindSheet onWillAppear.")},
      //   onAppear: () => {console.log("BindSheet onAppear.")},
      //   onWillDisappear: () => {
      //     console.log("BindSheet onWillDisappear.")
      //     this.text = this.voiceText
      //   },
      //   onDisappear: () => {console.log("BindSheet onDisappear.")}
      // })

      // Blank()
      Column() {
        if (this.recordVoice) {
          VoiceComponent({ onSend: this.onSend.bind(this) });
        } else {
          TextArea({ text: this.text })
            .placeholderColor($r('app.color.text_input_default_color'))
            .caretColor($r('app.color.text_input_default_care_color'))
            .backgroundColor($r('app.color.text_input_default_background_color'))
            .borderRadius(HomeConstants.CONVERSATION_DETAIL_BOTTOM_TEXT_RADIUS)
            .flexGrow(StyleConstants.FLEX_GROW_ONE)
            .padding({ right: $r('app.float.conversation_detail_bottom_text_padding') })
            .backgroundColor(Color.White)
            .enableKeyboardOnFocus(false)
            .enterKeyType(EnterKeyType.Send)
            .onChange((value: string) => {
              this.text = value;
            })
            .onSubmit(() => {
              this.onSend(this.text, 0);
              this.text = '';
            });
        }
      };

      Column() {
        StandardIcon({ icon: $r('app.media.ic_public_add_norm') });
      }
      .padding({
        right: $r('app.float.conversation_detail_bottom_padding'),
        left: $r('app.float.conversation_detail_bottom_padding'),
      })
      .onClick(() => {
        this.onOpenAddDlg();
      });
    }
    .width(StyleConstants.FULL_WIDTH)
    .height($r('app.float.conversation_detail_bottom_height'));
  }

  async getPermission(context: Context): Promise<boolean> {
    let atManager = abilityAccessCtrl.createAtManager();
    return new Promise((resolve, reject) => {
      // 获取录音权限
      atManager.requestPermissionsFromUser(context, ['ohos.permission.MICROPHONE'])
        .then((data) => {
          data.authResults.forEach(item => {
            if (item === 0) {
              console.log(`获取录音权限成功`);
              resolve(true);
            } else {
              console.error(`获取录音权限失败`);
              reject(false);
            }
          });
        }).catch(() => {
        console.error(`请求录音权限失败`);
        reject(false);
      });

    });
  }

  startListener() {
    const audioParam: speechRecognizer.AudioInfo = {
      audioType: 'pcm',
      sampleRate: 16000,
      soundChannel: 1,
      sampleBit: 16
    };
    const extraParam: Record<string, Object> = {
      'maxAudioDuration': 40000,
      'recognitionMode': 0
    };
    this.sessionId = new Date().getTime().toString();
    const recognizerParams: speechRecognizer.StartParams = {
      sessionId: this.sessionId, audioInfo: audioParam, extraParams: extraParam
    };
    this.asrEngine?.startListening(recognizerParams);
    console.log(TAG, `已触发 startListening`);
  }

  finishListener() {
    this.asrEngine?.finish(this.sessionId);
  }

  async createSREngine() {
    const extraParams: Record<string, Object> = {
      'locate': 'CN', 'recognizerMode': 'short'
    };
    const initParamsInfo: speechRecognizer.CreateEngineParams = {
      language: 'zh-CN', // 当前仅支持“zh_CN”中文
      online: 1, extraParams
    };
    try {
      this.asrEngine = await speechRecognizer.createEngine(initParamsInfo);
      console.log(TAG, `语音转文字引擎创建成功`);
      this.setListener();
    } catch (e) {
      console.error(TAG, `语音转文字引擎创建失败 ${e.code} ${e.message}`);
    }
  }

  // Setting callbacks
  setListener() {
    // 创建回调对象
    let setListener: speechRecognizer.RecognitionListener = {
      // 开始识别成功回调
      onStart: (sessionId: string, eventMessage: string) => {
        console.info(TAG, 'onStart sessionId: ' + sessionId + ' eventMessage: ' + eventMessage);
      },
      // 事件回调
      onEvent: (sessionId: string, eventCode: number, eventMessage: string) => {
        console.info(TAG,
          'onEvent sessionId: ' + sessionId + ' eventCode: ' + eventCode + 'eventMessage: ' + eventMessage);
      },
      // 识别结果回调，包括中间结果和最终结果
      onResult: (sessionId: string, result: speechRecognizer.SpeechRecognitionResult) => {
        console.info(TAG, 'onResult sessionId: ' + sessionId + ' result: ' + JSON.stringify(result));
        if (result.result) {
          this.voiceText = result.result;
        }
        if (result.isLast) {
          setTimeout(() => {
            this.show = false;
          }, 1000);
        }
      },
      // 识别完成回调
      onComplete: (sessionId: string, eventMessage: string) => {
        console.info(TAG, 'onComplete sessionId: ' + sessionId + ' eventMessage: ' + eventMessage);
      },
      // 错误回调，错误码通过本方法返回
      // 返回错误码1002200002，开始识别失败，重复启动startListening方法时触发
      // 更多错误码请参考错误码参考
      onError: (sessionId: string, errorCode: number, errorMessage: string) => {
        console.error(TAG,
          'onError sessionId: ' + sessionId + ' errorCode: ' + errorCode + ' errorMessage: ' + errorMessage);
      }
    };
    try {
      // 设置回调
      this.asrEngine?.setListener(setListener);
      console.log(TAG, `已设置监听回调`);
    } catch (e) {
      console.error(TAG, `设置监听回调失败`);
    }
  }

  @Builder
  myBuilder() {
    Column({ space: 15 }) {
      Text(this.voiceText)
        .height(60)
        .padding({ left: 20, right: 20 })
        .alignSelf(ItemAlign.Stretch);
    };

    Column() {
      Text('按住说话')
        .fontSize(14)
        .fontColor('#999');
    }
    .height(30);

    Stack() {
      Image($r('app.media.ic_public_voice'))
        .width(25);
    }
    .size({ width: 50, height: 50 })
    .backgroundColor('#999')
    .borderRadius(100)
    .outline({ width: 0 })
    .stateStyles({ pressed: this.pressedStyles })
    .onTouch(async (event) => {
      if (event.type === TouchType.Down) {
        this.startListener();
      } else if (event.type === TouchType.Up) {
        this.finishListener();
      }
    });
  }

  @Styles
  pressedStyles(): void {
    .backgroundColor('#f6f6f6')
    .outline({ width: 10, color: '#ffb1ffb8', radius: 100 });
  }
}
