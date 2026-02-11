import { HomeConstants as Const } from '../constant/HomeConstants';
import { getMode } from './../utils/Util';
import { window } from '@kit.ArkUI';
import { AudioRecorder } from '../viewmodel/AudioRecorder';

@Component
export struct VoiceComponent {
  @State bottomHeight: number = 0; // 底部系统导航栏高度
  @Consume('yMax') yMax: number; // Column高度最大值
  @Consume('yMin') yMin: number; // Column高度最小值
  @State isListening: boolean = false;
  @State count: number = Const.OPACITY_FALSE;
  @Consume('flagUpOpacity') flagUpOpacity: number; // 上划取消字样透明度
  @State flagInfoOpacity: number = Const.OPACITY_FALSE; // 消息条透明度
  @State maxNumber: number = Const.OPACITY_FALSE; // Column最大高度
  @State minNumber: number = Const.OPACITY_FALSE; // Column最小高度
  @State timeStart: number = Const.OPACITY_FALSE; // 初始时间戳
  @State timeEnd: number = Const.OPACITY_FALSE; // 结束时间戳
  @State timeAv: number = Const.OPACITY_FALSE; // 手势持续时间
  @Consume('waterRipplesBg') waterRipplesBg: Resource;
  // 取消识别背景色
  @Consume('backgroundCancel') backgroundCancel: Color;
  // 取消识别字体颜色
  @Consume('fontColorCancel') fontColorCancel: Color;
  // 识别文字背景色
  @Consume('backgroundWord') backgroundWord: Color;
  // 识别文字字体颜色
  @Consume('fontColorWord') fontColorWord: Color;
  // 松开发送背景色
  @Consume('backgroundVoice') backgroundVoice: Color;
  // 松开发送字体颜色
  @Consume('fontColorVoice') fontColorVoice: Color;
  // 当前模式
  @Consume('mode') mode: number;
  avoidAreaType: number = window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR;
  // 创建音频录制与播放实例
  avRecord = new AudioRecorder();
  onSend = (text: string, type: number): void => {
  };

  build() {
    Button($r('app.string.voice_record_dynamic_effect_button'))
      .width('100%')
      .height(12)
      .type(ButtonType.Normal)
      .borderRadius(Const.CONVERSATION_DETAIL_BOTTOM_TEXT_RADIUS)
      .backgroundColor(Color.White)
      .width($r('app.integer.voice_record_dynamic_effect_width_button'))
      .height($r('app.integer.voice_record_dynamic_effect_height_button'))
      .fontColor(Color.Black)
      .gesture(
        GestureGroup(GestureMode.Sequence,
          LongPressGesture()
            .onAction(() => {
              this.mode = Const.VOICE;
              // 获取时间戳
              this.timeStart = Math.floor(new Date().getTime() / Const.ANIMATION_DURATION);
              this.flagInfoOpacity = Const.OPACITY_FALSE;
              this.isListening = !this.isListening;
              this.flagUpOpacity = Const.OPACITY_TRUE;
              this.avRecord.startRecordingProcess(this.getUIContext());
              // 每隔100ms获取一次振幅
              this.count = setInterval(() => {
                if (this.avRecord.maxAmplitude > Const.MIN_AMPLITUDE) {
                  this.maxNumber = (this.avRecord.maxAmplitude) / Const.MAX_AMPLITUDE * Const.COLUMN_HEIGHT;
                  this.maxNumber = this.maxNumber >= 60 ? 60 : this.maxNumber;
                  this.minNumber = this.maxNumber - Const.HEIGHT_MIN;
                } else {
                  this.maxNumber = Const.OPACITY_FALSE;
                  this.minNumber = Const.OPACITY_FALSE;
                }
                if (this.isListening) {
                  this.getUIContext().animateTo({ duration: Const.ANIMATION_DURATION, curve: Curve.EaseInOut }, () => {
                    this.yMax = Math.round(Math.random() * 60);
                    this.yMin = Math.round(Math.random() * 20);
                  });
                }
              }, Const.SET_INTERVAL_TIME);
            })
            .onActionEnd(() => {
              clearInterval(this.count);
              this.flagInfoOpacity = Const.OPACITY_TRUE;
              this.yMax = Const.OPACITY_FALSE;
              this.yMin = Const.OPACITY_FALSE;
              this.avRecord.stopRecordingProcess();
            }),
          // 上划左边取消，右边转文字
          PanGesture({ direction: PanDirection.Left | PanDirection.Right | PanDirection.Up, distance: 50 })
            .onActionStart((event: GestureEvent) => {
              const offsetX = event.offsetX;
              const offsetY = event.offsetY;
              // 0=语音录制，1=转文字，2=取消
              this.mode = getMode(offsetX, offsetY);
              this.updateStateByMode();
            })
            .onActionUpdate((event: GestureEvent) => {
              const offsetX = event.offsetX;
              const offsetY = event.offsetY;
              // 0=语音录制，1=转文字，2=取消
              this.mode = getMode(offsetX, offsetY);
              this.updateStateByMode();
            })
            .onActionEnd(() => {
              this.doGestureEndBusiness();
            })
        )
          .onCancel(() => {
            if (this.timeStart === Const.OPACITY_FALSE) {
              this.getUIContext().getPromptAction().showToast({
                message: $r('app.string.voice_record_verify_too_short'),
                duration: 1000
              });
              return;
            }
            this.doGestureEndBusiness();
          })
      );
  }

  //根据识别模式设置不同样式
  updateStateByMode(): void {
    if (this.mode === Const.VOICE) {
      // 语音识别
      this.backgroundVoice = Color.White;
      this.fontColorVoice = Color.Black;
      this.waterRipplesBg = $r('app.string.voice_record_water_ripples_bg');
      this.fontColorCancel = Color.White;
      this.backgroundCancel = Color.Gray;
      this.fontColorWord = Color.White;
      this.backgroundWord = Color.Gray;
    } else if (this.mode === Const.TEXT) {
      // 转文字
      this.fontColorWord = Color.Black;
      this.backgroundWord = Color.White;
      this.waterRipplesBg = $r('app.string.voice_record_water_ripples_bg');
      this.fontColorCancel = Color.White;
      this.backgroundCancel = Color.Gray;
      this.backgroundVoice = Color.Gray;
      this.fontColorVoice = Color.White;
    } else if (this.mode === Const.CANCEL) {
      // 取消
      this.fontColorCancel = Color.Black;
      this.backgroundCancel = Color.White;
      this.waterRipplesBg = $r('app.string.voice_record_water_ripples_bg_over');
      this.fontColorWord = Color.White;
      this.backgroundWord = Color.Gray;
      this.backgroundVoice = Color.Gray;
      this.fontColorVoice = Color.White;
    }
  }

  //手势结束业务
  doGestureEndBusiness(): void {
    // 发送语音，计算时间
    if (this.mode === Const.VOICE) {
      this.timeEnd = Math.floor(new Date().getTime() / Const.ANIMATION_DURATION);
      this.timeAv = this.timeEnd - this.timeStart;
      this.onSend(this.timeAv.toString(), 2);
      // content: new String(this.timeAv).toString()

    } else if (this.mode === Const.TEXT) {
      this.onSend('默认文字', 0);
      // content: Const.VERIFY_TEXT

    }
    this.resetState();
    clearInterval(this.count);
    this.isListening = false;
    this.getUIContext().animateTo({ duration: Const.OPACITY_FALSE }, () => {
      this.yMax = Const.OPACITY_FALSE;
      this.yMin = Const.OPACITY_FALSE;
    });
    this.flagUpOpacity = Const.OPACITY_FALSE;
    if (this.mode === Const.VOICE) {
      this.flagInfoOpacity = Const.OPACITY_TRUE;
    }
    this.avRecord.stopRecordingProcess();
  }

  //重置状态
  resetState(): void {
    this.backgroundCancel = Color.Gray;
    this.fontColorCancel = Color.White;
    this.backgroundWord = Color.Gray;
    this.fontColorWord = Color.White;
    this.backgroundVoice = Color.White;
    this.fontColorVoice = Color.Black;
    this.waterRipplesBg = $r('app.string.voice_record_water_ripples_bg');
    this.timeStart = Const.OPACITY_FALSE; // 初始时间戳
    this.timeEnd = Const.OPACITY_FALSE;
  }
}