import { BreakpointSystem } from '../common/utils/BreakpointSystem';
import { StyleConstants } from '../common/constants/StyleConstants';
import { BreakpointConstants } from '../common/constants/BreakpointConstants';
import { Live } from '../live/components/Live';
import { AllClass } from '../news/components/AllClass';
import { Comment } from '../news/components/Comment';
import { NewsContent } from '../news/components/NewsContent';
import { PullToRefreshNews } from '../news/components/PullToRefreshNews';
import { MyComment } from '../personal/components/MyComment';
import { Personal } from '../personal/components/Personal';
import { VideoPage } from '../video/components/VideoPage';
import { VideoPlayer } from '../video/components/VideoPlayer';
import { PageConstants } from '../constants/PageConstants';
import { buttonInfo, ButtonInfoModel } from '../viewmodel/MainPageData';
import { LoginPage } from './LoginPage';
import { VerifyPage } from './VerifyPage';

@Entry
@Component
struct MainPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @StorageLink('IndexPage') currentPageIndex: number = 0;
  private breakpointSystem = new BreakpointSystem();
  @Provide('pageStack') pageStack: NavPathStack = new NavPathStack();

  aboutToAppear() {
    this.breakpointSystem.register(this.getUIContext());
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }

  build() {
    Navigation(this.pageStack) {
      Column() {
        Tabs({
          barPosition: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? BarPosition.Start :
          BarPosition.End,
          index: this.currentPageIndex
        }) {
          TabContent() {
            PullToRefreshNews()
              .height('100%')
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.HOME_INDEX]))

          TabContent() {
            VideoPage()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.VIDEO_INDEX]))

          TabContent() {
            Live()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.LIVE_INDEX]))

          TabContent() {
            Personal()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.PERSONAL_INDEX]))
        }
        .barWidth(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
        $r('app.float.bar_width') : StyleConstants.FULL_WIDTH)
        .barHeight(70)
        .vertical(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG)
        .scrollable(false)
        .padding({ bottom: 16 })
        .onChange((index: number) => {
          this.currentPageIndex = index;
        })

      }
      .backgroundColor($r('app.color.page_background'))
    }
    .hideTitleBar(true)
    .navDestination(this.pageMap)
    .mode(NavigationMode.Stack)

  }

  @Builder
  pageMap(name: string) {
    if (name === 'NewsContent') {
      NewsContent()
    } else if (name === 'AllClass') {
      AllClass()
    } else if (name === 'Comment') {
      Comment()
    } else if (name === 'LoginPage') {
      LoginPage()
    } else if (name === 'VerifyPage') {
      VerifyPage()
    } else if (name === 'VideoPlayer') {
      VideoPlayer()
    } else if (name === 'MyComment') {
      MyComment()
    } else if (name === 'PullToRefreshNews') {
      PullToRefreshNews()
    }
  }

  @Builder
  BottomNavigation(button: ButtonInfoModel) {
    Column({ space: PageConstants.BUTTON_SPACE }) {
      Image(this.currentPageIndex === button.index ? button.selectImg : button.img)
        .objectFit(ImageFit.Contain)
        .width($r('app.float.main_image_size'))
        .height($r('app.float.main_image_size'))
      Text(button.title)
        .fontColor(this.currentPageIndex === button.index ? $r('app.color.focus_color') : Color.Black)
        .opacity(this.currentPageIndex === button.index ? StyleConstants.FULL_OPACITY : StyleConstants.SIXTY_OPACITY)
        .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
        .textAlign(TextAlign.Center)
        .fontSize($r('app.float.micro_font_size'))
    }
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM])
    .width(StyleConstants.FULL_WIDTH)
    .height(StyleConstants.FULL_HEIGHT)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}
