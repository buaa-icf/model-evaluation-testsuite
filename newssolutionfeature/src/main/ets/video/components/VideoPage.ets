import { VIDEO_DATA } from '../../common/viewmodel/VideoModel';

@Component
export struct VideoPage {
  @State message: string = 'Hello World';
  @State videoSrc: Resource = $rawfile('videoTest.mp4')
  @State previewUri: Resource = $r('app.media.preview')
  @State curRate: PlaybackSpeed = PlaybackSpeed.Speed_Forward_1_00_X
  @State isAutoPlay: boolean = false
  @State showControls: boolean = true
  @State currentIndex: number = 0
  @State selectedIndex: number = 0
  private buildController: TabsController = new TabsController()
  controller: VideoController = new VideoController()
  private arr: Resource[] = VIDEO_DATA
  @Consume('pageStack') pageStack: NavPathStack;

  @Builder
  tabBuilder(index: number, name: string) {
    Column() {
      Text(name)
        .fontColor(Color.Red)
        .fontSize(16)
        .fontWeight(500)
        .lineHeight(22)
        .margin({ top: 47, bottom: 7 })
      Divider()
        .strokeWidth(2)
        .color(Color.Red)
        .opacity(1)
        .width(28)
    }
    .width('100%')
    .backgroundColor('rgba(241, 243, 245, 1)')
  }

  @Builder
  VideoTab() {
    Tabs({ barPosition: BarPosition.Start, index: this.currentIndex, controller: this.buildController }) {
      TabContent() {
        Grid() {
          ForEach(this.arr, (item: Resource) => {
            GridItem() {
              Image(item)
                .width('90%')
                .height(104)
                .borderRadius(4)
                .onClick(() => {
                  this.pageStack.pushPathByName('VideoPlayer', null)
                })
            }
          })
        }
        .columnsTemplate('1fr 1fr')
        .scrollBar(BarState.On)
        .rowsGap(16)
        .padding({ top: 16 })
        .margin({ left: 10, right: 10 })
      }
      .tabBar(this.tabBuilder(0, '视频'))
    }
    .animationDuration(400)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
    .barHeight(80)
  }

  build() {
    Column() {
      this.VideoTab()
    }
    .backgroundColor(Color.White)
  }
}
