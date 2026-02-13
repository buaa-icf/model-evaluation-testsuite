import { StyleConstants } from '../common/constants/StyleConstants';
import { Logger } from '../common/utils/Logger';
import { BreakpointSystem } from '../common/utils/BreakpointSystem';
import { PageConstants } from '../constants/PageConstants';

@Entry
@Component
struct SplashPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  private breakpointSystem = new BreakpointSystem();
  private timeOutId: number = 0;

  build() {
    Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center }) {
      Column() {
        Image($r('app.media.splash_bg'))
          .height(StyleConstants.FULL_HEIGHT)
          .width(StyleConstants.FULL_WIDTH)
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .flexGrow(StyleConstants.FLEX_GROW)

    }
    .height(StyleConstants.FULL_HEIGHT)
    .width(StyleConstants.FULL_WIDTH)
    .backgroundColor($r('app.color.page_background'))
  }

  aboutToAppear() {
    this.breakpointSystem.register(this.getUIContext());
    this.timeOutId = setTimeout(() => {
      this.getUIContext().getRouter().replaceUrl(
        {
          url: 'pages/MainPage'
        }
      )
        .catch((err: Error) => {
          Logger.error(JSON.stringify(err));
        })
    }, PageConstants.DELAY_TIME);
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }
}