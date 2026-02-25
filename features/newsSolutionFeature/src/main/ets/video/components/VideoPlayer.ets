import { mediaquery, window } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { Logger } from '../../common/utils/Logger';

@Component
export struct VideoPlayer {
  @State message: string = 'Hello World';
  @State videoSrc: Resource = $rawfile('videoTest.mp4')
  @State previewUri: Resource = $r('app.media.ic_first')
  @State curRate: PlaybackSpeed = PlaybackSpeed.Speed_Forward_1_00_X
  @State isAutoPlay: boolean = false
  @State showControls: boolean = true
  controller: VideoController = new VideoController()
  @Consume('pageStack') pageStack: NavPathStack;
  listener = this.getUIContext().getMediaQuery().matchMediaSync('(orientation: landscape)'); //监听横屏事件

  onPortrait(mediaQueryResult: mediaquery.MediaQueryResult) {
    Logger.info('mediaQueryResult.matches:' + mediaQueryResult.matches)
    if (mediaQueryResult.matches) {
      // do something here
    } else {
      // do something here
    }
  }

  aboutToAppear(): void {

    let windowClass: window.Window | undefined = undefined;
    try {
      let promise = window.getLastWindow(this.getUIContext().getHostContext());
      promise.then((data) => {
        windowClass = data;
        //2.窗口实例使用setPreferredOrientation方法，设置窗口的显示方向，PROTRAIT为固定竖屏，其他方向可参照参考链接
        let orientation = window.Orientation.AUTO_ROTATION;
        try {
          //let windowClass: window.Window = window.findWindow('test');
          windowClass.setPreferredOrientation(orientation, (err: BusinessError) => {
            const errCode: number = err.code;
            if (errCode) {
              Logger.error('Failed to set window orientation. Cause: ' + JSON.stringify(err));
              return;
            }
            Logger.info('Succeeded in setting window orientation.');
          });
        } catch (exception) {
          Logger.error('Failed to set window orientation. Cause: ' + JSON.stringify(exception));
        }
        Logger.info('Succeeded in creating the window. Data:' + JSON.stringify(data));
      }).catch((err: BusinessError) => {
        Logger.error('Failed to create the Window. Cause:' + JSON.stringify(err));
      });
    } catch (exception) {
      Logger.error('Failed to create the window. Cause: ' + JSON.stringify(exception));
    }
  }

  aboutToDisappear(): void {
    window.getLastWindow(this.getUIContext().getHostContext()).then((windowClass) => {
      windowClass.setPreferredOrientation(window.Orientation.PORTRAIT)
    })
  }

  build() {
    NavDestination() {
      Video({
        src: this.videoSrc,
        previewUri: this.previewUri,
        currentProgressRate: this.curRate,
        controller: this.controller
      })
        .autoPlay(this.isAutoPlay)
        .controls(true)
        .height('100%')
        .width('100%')
    }
    .hideTitleBar(true)
  }
}
