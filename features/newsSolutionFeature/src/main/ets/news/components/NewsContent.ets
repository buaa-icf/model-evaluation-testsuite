import { Logger } from '../../common/utils/Logger';
import { PreferenceModel } from '../../common/preferences/Preferences';
import { StyleConstants } from '../../common/constants/StyleConstants';
import dayjs from 'dayjs'
import { textToSpeech } from '@kit.CoreSpeechKit';
import { BusinessError } from '@kit.BasicServicesKit';
import web_webview from '@ohos.web.webview';
import business_error from '@ohos.base';

let ttsEngine: textToSpeech.TextToSpeechEngine;

@CustomDialog
struct Speech {
  @State flag: boolean = true
  controller: CustomDialogController
  @State originalText: string = ''
  @Prop webResult: string
  private step: number = 6
  private loop: number = Number.POSITIVE_INFINITY
  private fromStart: boolean = true
  @State src: string = ''

  // 调用speak播报方法
  // 未初始化引擎时调用speak方法，返回错误码1003400007，合成及播报失败
  private speak() {
    let extraParam1: Record<string, Object> =
      { 'style': 'interaction-broadcast', 'locate': 'CN', 'name': 'EngineName' };
    let initParamsInfo: textToSpeech.CreateEngineParams = {
      language: 'zh-CN',
      person: 0,
      online: 1,
      extraParams: extraParam1
    };

    // 设置创建引擎参数
    let speakListener: textToSpeech.SpeakListener = {
      // 开始播报回调
      onStart(requestId: string, response: textToSpeech.StartResponse) {
        Logger.info(`onStart, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 完成播报回调
      onComplete(requestId: string, response: textToSpeech.CompleteResponse) {
        Logger.info(`onComplete, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 停止播报完成回调，调用stop方法并完成时会触发此回调
      onStop(requestId: string, response: textToSpeech.StopResponse) {
        Logger.info(`onStop, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 返回音频流
      onData(requestId: string, audio: ArrayBuffer, response: textToSpeech.SynthesisResponse) {
        Logger.info(`onData, requestId: ${requestId} sequence: ${JSON.stringify(response)} audio: ${JSON.stringify(audio)}`);
      },
      // 错误回调，播报过程发生错误时触发此回调
      // 未创建引擎时调用speak方法时返回错误码1003400007，合成及播报失败
      // 连续调用两次speak，第二次speak会返回错误码1003400006，服务正忙碌
      onError(requestId: string, errorCode: number, errorMessage: string) {
        Logger.error(`onError, requestId: ${requestId} errorCode: ${errorCode} errorMessage: ${errorMessage}`);
      }
    };

    // 调用createEngine方法
    textToSpeech.createEngine(initParamsInfo,
      (err: BusinessError, textToSpeechEngine: textToSpeech.TextToSpeechEngine) => {
        if (!err) {
          Logger.info('Succeeded in creating engine.');
          // 接收创建引擎的实例
          ttsEngine = textToSpeechEngine;
          // 设置回调
          ttsEngine.setListener(speakListener);
          // 设置播报相关参数
          let extraParam: Record<string, Object> = {
            'queueMode': 0,
            'speed': 1,
            'volume': 2,
            'pitch': 1,
            'languageContext': 'zh-CN',
            'audioType': 'pcm',
            'soundChannel': 3,
            'playType': 1
          }
          let speakParams: textToSpeech.SpeakParams = {
            requestId: '123456789-c', // requestId在同一实例内仅能用一次，请勿重复设置
            extraParams: extraParam
          };
          // 调用speak播报方法
          ttsEngine.speak(this.webResult, speakParams);
        } else {
          // 创建引擎失败时返回错误码1003400005，可能原因：引擎不存在、资源不存在、创建引擎超时
          Logger.error(`Failed to create engine. Code: ${err.code}, message: ${err.message}.`);
        }
      });

  };

  build() {
    Column() {
      Row() {
        if (this.flag) {
          Image($r('app.media.ic_pause')).width(20)
            .margin({ left: 10, right: 6 })
            .onClick(() => {
              ttsEngine.stop();
              // 释放引擎
              ttsEngine.shutdown();
              this.flag = !this.flag
            })
        } else {
          Image($r('app.media.ic_play_fill')).width(20)
            .margin({ left: 10, right: 6 })
            .onClick(() => {
              this.flag = true
              this.speak()
            })
        }

        Column() {
          Row() {
            Text('文章标题')

            Image($r('app.media.xmark')).width(20)
              .onClick(() => {
                this.controller.close()
              })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .margin({ bottom: 2, left: 5, right: 5 })
          .width('85%')

          Marquee({
            start: true,
            step: this.step,
            loop: this.loop,
            fromStart: this.fromStart,
            src: this.webResult + this.src
          })
            .width('85%')
            .margin({ left: 5, right: 5, top: 5 })
            .fontSize(14)
            .fontWeight('regular')
            .fontColor(Color.Grey)
        }
      }
      .width('100%')
    }
    .justifyContent(FlexAlign.Center)
    .height('100%')
  }
}

@CustomDialog
struct Heart {
  @Prop heartFlag: boolean
  controller: CustomDialogController

  build() {
    Column() {
      if (this.heartFlag === true) {
        Row({ space: 8 }) {
          Image($r('app.media.icon'))
            .width(17)
          Text('点赞成功')
            .fontSize(14)
            .fontWeight(400)
            .height('40vp')
        }
      } else {
        Text('取消点赞')
          .fontSize(14)
          .fontWeight(400)
          .height('40vp')
      }
    }
  }
}

@CustomDialog
struct Collect {
  @Prop collectFlag: boolean
  controller: CustomDialogController

  build() {
    Column() {
      if (this.collectFlag === true) {
        Text('收藏成功')
          .height('40vp')
          .onClick(() => {
            this.collectFlag = !this.collectFlag
          })
      } else {
        Text('取消收藏')
          .height('40vp')
      }
    }
  }
}

@Component
export struct NewsContent {
  @State heartFlag: boolean = false
  @State collectFlag: boolean = false
  @State isShowSheet: boolean = false;
  @StorageProp('newsData') newsData: string[] = ['文章分析的很好，点赞！', '文章分析的很好，点赞！']
  @State message: string = 'Hello World';
  private name: string = '晓明'
  private newsName: string = 'xx日报'
  @State comment: string = ''
  @State firstComment: string = ''
  @State collect: boolean = false
  @State good: boolean = false
  @State customHeight: number = 320;
  @State text: string = ''
  @State isStateEffect: boolean = false
  @State num: number = 0.3
  @Consume('pageStack') pageStack: NavPathStack;
  controller: web_webview.WebviewController = new web_webview.WebviewController();
  @State webResult: string = ''
  preference = new PreferenceModel()
  dialogController: CustomDialogController = new CustomDialogController({
    builder: Speech({ flag: true, webResult: this.webResult }),
    alignment: DialogAlignment.Bottom,
    height: 64,
    offset: { dx: 0, dy: -80 },
    cornerRadius: 4,
    maskColor: Color.Transparent,
    shadow: ShadowStyle.OUTER_DEFAULT_MD
  })
  dialogController3: CustomDialogController = new CustomDialogController({
    builder: Heart({ heartFlag: this.heartFlag }),
    alignment: DialogAlignment.Bottom,
    width: '30%',
    height: '40vp',
    offset: { dx: 0, dy: -80 },
    maskColor: Color.Transparent,
    shadow: ShadowStyle.OUTER_DEFAULT_MD
  })
  dialogController4: CustomDialogController = new CustomDialogController({
    builder: Collect({ collectFlag: this.collectFlag }),
    alignment: DialogAlignment.Bottom,
    width: '30%',
    height: '40vp',
    offset: { dx: 0, dy: -80 },
    maskColor: Color.Transparent,
    shadow: ShadowStyle.OUTER_DEFAULT_MD
  })
  textAreaController: TextAreaController = new TextAreaController()

  dayjs(): string {
    let time: string = dayjs().format('YYYY-MM-DD HH:mm:ss')
    return time
  }

  // 调用speak播报方法
  // 未初始化引擎时调用speak方法，返回错误码1003400007，合成及播报失败
  private speak() {
    let extraParam1: Record<string, Object> =
      { 'style': 'interaction-broadcast', 'locate': 'CN', 'name': 'EngineName' };
    let initParamsInfo: textToSpeech.CreateEngineParams = {
      language: 'zh-CN',
      person: 0,
      online: 1,
      extraParams: extraParam1
    };

    // 设置创建引擎参数
    let speakListener: textToSpeech.SpeakListener = {
      // 开始播报回调
      onStart(requestId: string, response: textToSpeech.StartResponse) {
        Logger.info(`onStart, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 完成播报回调
      onComplete(requestId: string, response: textToSpeech.CompleteResponse) {
        Logger.info(`onComplete, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 停止播报完成回调，调用stop方法并完成时会触发此回调
      onStop(requestId: string, response: textToSpeech.StopResponse) {
        Logger.info(`onStop, requestId: ${requestId} response: ${JSON.stringify(response)}`);
      },
      // 返回音频流
      onData(requestId: string, audio: ArrayBuffer, response: textToSpeech.SynthesisResponse) {
        Logger.info(`onData, requestId: ${requestId} sequence: ${JSON.stringify(response)} audio: ${JSON.stringify(audio)}`);
      },
      // 错误回调，播报过程发生错误时触发此回调
      // 未创建引擎时调用speak方法时返回错误码1003400007，合成及播报失败
      // 连续调用两次speak，第二次speak会返回错误码1003400006，服务正忙碌
      onError(requestId: string, errorCode: number, errorMessage: string) {
        Logger.error(`onError, requestId: ${requestId} errorCode: ${errorCode} errorMessage: ${errorMessage}`);
      }
    };

    // 调用createEngine方法
    textToSpeech.createEngine(initParamsInfo,
      (err: BusinessError, textToSpeechEngine: textToSpeech.TextToSpeechEngine) => {
        if (!err) {
          Logger.info('Succeeded in creating engine.');
          // 接收创建引擎的实例
          ttsEngine = textToSpeechEngine;
          // 设置回调
          ttsEngine.setListener(speakListener);
          // 设置播报相关参数
          let extraParam: Record<string, Object> = {
            'queueMode': 0,
            'speed': 1,
            'volume': 2,
            'pitch': 1,
            'languageContext': 'zh-CN',
            'audioType': 'pcm',
            'soundChannel': 3,
            'playType': 1
          }
          let speakParams: textToSpeech.SpeakParams = {
            requestId: '123456789-b', // requestId在同一实例内仅能用一次，请勿重复设置
            extraParams: extraParam
          };
          // 调用speak播报方法
          ttsEngine.speak(this.webResult, speakParams);
        } else {
          // 创建引擎失败时返回错误码1003400005，可能原因：引擎不存在、资源不存在、创建引擎超时
          Logger.error(`Failed to create engine. Code: ${err.code}, message: ${err.message}.`);
        }
      });

  };

  @Builder
  ConTitle() {
    Column() {
      Flex({ direction: FlexDirection.Row, alignItems: ItemAlign.Center }) {
        Image($r('app.media.chevron_backward'))
          .width(42)
          .margin({
            left: 16,
            top: 48,
            bottom: 14
          })
          .onClick(() => {
            this.pageStack.pop()
          })
        Text('新闻详情')
          .fontSize(20)
          .fontWeight(700)
          .fontColor(Color.Black)
          .margin({
            left: 14,
            right: 16,
            top: 48,
            bottom: 14
          })
        Blank()
        Image($r('app.media.more'))
          .width(42)
          .margin({
            right: 16,
            top: 48,
            bottom: 14
          })
      }
    }
  }

  @Builder
  CommentSheet() {
    Column() {
      TextArea({ placeholder: '我来说两句...', text: this.comment, controller: this.textAreaController })
        .backgroundColor(Color.White)
        .maxLength(300)
        .height(160)
        .margin({ left: 16, right: 16 })
        .showCounter(true,
          { thresholdPercentage: 0, highlightBorder: true })//计数器显示效果为用户当前输入字符数/最大字符限制数。最大字符限制数通过maxLength()接口设置。
        //如果用户当前输入字符数达到最大字符限制乘50%（thresholdPercentage）。字符计数器显示。
        //用户设置highlightBorder为false时，配置取消红色边框。不设置此参数时，默认为true。
        .onFocus(() => {
          this.customHeight = 500
        })
        .onBlur(() => {
          this.customHeight = 300
        })
        .onChange((value: string) => {
          this.comment = value
          if (this.firstComment !== value && value !== null && value !== '') {
            this.isStateEffect = true
            this.num = 1
          } else {
            this.num = 0.4
          }
        })

      Row() {
        Text('0/300')
          .fontSize(10)
          .fontWeight(500)
          .fontColor('rgba(0, 0, 0, 0.4)')
      }
      .width('100%')
      .justifyContent(FlexAlign.End)
      .offset({
        x: -30,
        y: -20
      })

      Row() {

        Button('提交', { type: ButtonType.Capsule, stateEffect: this.isStateEffect })
          .opacity(this.num)
          .width('100%')
          .margin({
            top: 6
          })
          .fontColor(Color.White)
          .borderRadius(20)
          .backgroundColor(Color.Red)
          .onClick(() => {
            if (this.comment === null || this.comment === '' || this.comment.trim() === '') {
              this.getUIContext().getPromptAction().showToast({
                message: '请输入内容再提交',
                offset: {
                  dx: 0,
                  dy: -200
                }
              });
            }
            this.isShowSheet = false
            this.newsData.push(this.comment)
            AppStorage.setOrCreate('newsData', this.newsData)
          })
      }
      .width('100%')
      .padding({
        left: 16,
        right: 16
      })
    }
  }

  @Builder
  Web() {
    Column() {
      Web({ src: $rawfile('news.html'), controller: this.controller })
        .javaScriptAccess(true)

        .onPageEnd(e => {
          try {
            this.controller.runJavaScript('getSpan()', (error, result) => {
              if (error) {
                let e: business_error.BusinessError = error as business_error.BusinessError;
                Logger.error(`run JavaScript error, ErrorCode: ${e.code},  Message: ${e.message}`);
                return;
              }
              if (result) {
                let text: string[] = JSON.parse(result) || []

                text.map((item) => {
                  this.webResult += item
                })
                Logger.info(`The test() return value is: ${result}`)
              }
            });
            if (e) {
              Logger.info('url: ', e.url);
            }
          } catch (error) {
            let e: business_error.BusinessError = error as business_error.BusinessError;
            Logger.error(`ErrorCode: ${e.code},  Message: ${e.message}`);
          }
        })
        .height(540)
    }
    .margin({
      top: 18
    })
  }

  @Builder
  ContentTitle() {
    Column() {
      Text('文章标题')
        .fontSize(20)
        .fontWeight(800)

      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween }) {
        Row() {
          Text('作者：')
            .fontSize(14)
            .fontWeight(500)
          Text(this.name)
            .fontSize(14)
            .fontWeight(500)
        }

        Image($r('app.media.play_circle_fill'))
          .width(25)
          .onClick(() => {
            this.dialogController.open()
            this.speak();
          })
      }
      .width(StyleConstants.FULL_WIDTH)
      .align(Alignment.Start)
      .margin({ top: 16 })

      Row() {
        Text(this.dayjs())
          .fontSize(12)
          .fontWeight('regular ')
          .fontColor('rgba(0, 0, 0, 0.6)')
          .margin({
            top: 8
          })


        Text('播报').fontColor(Color.Red).fontSize(12)
          .onClick(() => {
            this.dialogController.open()
            this.speak();
          })
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .width(StyleConstants.FULL_WIDTH)
      .align(Alignment.Start)

      Row({ space: 10 }) {
        Image($r('app.media.book'))
          .width(17)
        Text($r('app.string.notice'))
          .fontSize(14)
          .fontWeight(400)
          .fontColor(Color.Black)
      }
      .width('100%')
      .justifyContent(FlexAlign.Start)
      .backgroundColor('#F1F3F5')
      .borderRadius(8)
      .padding({
        top: 12,
        bottom: 12,
        left: 8
      })
      .margin({
        top: 18
      })

      this.Web()

      Column() {
        Row() {
          Text('来源：').margin({ right: '12vp' }).fontColor(Color.Grey)
          Text(this.newsName).fontColor(Color.Grey)
        }
        .width(StyleConstants.FULL_WIDTH)
        .align(Alignment.Start)

        Row() {
          Text('编辑：').margin({ right: '12vp' }).fontColor(Color.Grey)
          Text(this.name).fontColor(Color.Grey)
        }
        .width(StyleConstants.FULL_WIDTH)
        .align(Alignment.Start)
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: '12vp' })
    }
    .margin(16)
  }

  @Builder
  Comment() {
    Row() {
      TextArea({ placeholder: '写评论' })
        .height(32)
        .backgroundColor(Color.White)
        .width('60%')
        .focusOnTouch(false)
        .margin({
          left: 16, top: 8, bottom: 36
        }) // 通过选定的半模态接口，绑定模态展示界面，style中包含两个参数，一个是设置半模态的高度，不设置时默认高度是Large，
        // 一个是是否显示控制条DragBar，默认是true显示控制条，通过onDisappear控制状态变量变换。
        .bindSheet(this.isShowSheet, this.CommentSheet(), {
          height: this.customHeight,
          dragBar: false,
          maskColor: Color.Transparent,
          title: { title: '写评论' },
          onDisappear: () => {
          },
          onWillDismiss: (() => {
            this.isShowSheet = false
          }),
        })
        .onClick(() => {
          this.isShowSheet = true
        })

      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.Center }) {
        Image($r('app.media.text_clipboard'))
          .width(17)
          .margin({ right: 18 })
          .onClick(() => {
            this.pageStack.pushPathByName('Comment', null)
          })

        Image(this.heartFlag ? $r('app.media.heart_fill') : $r('app.media.heart'))
          .width(17)
          .margin({ right: 18 })
          .onClick(() => {
            this.heartFlag = !this.heartFlag
            this.dialogController3.open()
          })

        Image(this.collectFlag ? $r('app.media.star_fill') : $r('app.media.star'))
          .width(17)
          .margin({ right: 18 })
          .onClick(() => {
            this.collectFlag = !this.collectFlag
            this.dialogController4.open()
          })
      }
      .width('40%')
      .margin({
        top: 8, bottom: 36, right: 16
      })
    }
    .height(88)
    .backgroundColor('#F1F2F3')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM])
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column }) {
        this.ConTitle()

        Scroll() {
          this.ContentTitle()
        }
        .width('100%')
        .height(1)
        .flexGrow(1)
        .flexShrink(1)
        .flexBasis(1)

        this.Comment()
      }
      .height('100%')
    }
    .hideTitleBar(true)
  }
}
