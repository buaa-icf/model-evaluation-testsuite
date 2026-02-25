import { StyleConstants } from '../../common/constants/StyleConstants';

@Component
export struct AllClass {
  @State message: string = 'Hello World'
  @State dataSource: string[] =
    ['头条', '政情', '时评', '汽车', '视觉', '经济', '文化', '民生', '文件', '理论', '人事', '活动', '风采', '专题']
  @State countSource: string[] =
    ['玄武', '秦淮', '建邺', '鼓楼', '浦口', '栖霞', '雨花台', '江宁', '六合', '溧水', '高淳']
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageLink('IndexPage') currentPageIndex: number = 0;

  @Builder
  Title() {
    Column() {
      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
        Text('华为日报')
          .height(28)
          .width(88)
          .fontColor('#FFFFFF')
          .fontSize(20)
          .fontWeight(900)
          .margin({ left: 14, top: 48, bottom: 12 })

        Row() {
          Image($r('app.media.magnifyingglass'))
            .width(16)
            .height(16)
            .margin({ left: 12 })
          Text('搜索你想要的内容')
            .width(144)
            .height(22)
            .fontSize(14)
            .fontFamily('鸿蒙黑体')
            .fontColor('rgba(0, 0, 0, 0.6)')
            .fontWeight(400)
            .margin({ left: 12 })
        }
        .alignItems(VerticalAlign.Center)
        .borderRadius(24)
        .height(28)
        .width(192)
        .backgroundColor(Color.White)
        .margin({
          left: 14,
          right: 16,
          top: 48,
          bottom: 12
        })

        Image($r('app.media.scan'))
          .height(24)
          .width(24)
          .margin({ right: 18, top: 48, bottom: 12 })
      }
      .backgroundColor('#E84026')
      .height(100)
    }
  }

  @Builder
  Mine() {
    Column() {
      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween }) {
        Row() {
          Text('我的频道')
            .fontSize(14)
            .width(56)
            .height(20)
            .fontColor(Color.Black)
            .fontWeight(500)
            .lineHeight(20)

          Text('点击进入频道')
            .fontSize(12)
            .fontWeight('regular ')
            .fontColor('rgba(0, 0, 0, 0.6)')
            .width(72)
            .height(16)
            .margin({
              left: 10
            })
        }
        .justifyContent(FlexAlign.Start)
        .padding({
          left: 16
        })

        Row() {
          Text('编辑')
            .fontSize(14)
            .width(28)
            .height(20)
            .margin({ right: 8 })
            .fontWeight('regular ')
            .fontColor('#E84026')

          Image($r('app.media.xmark'))
            .width(13)
            .height(13)
            .margin({
              right: 16
            })
            .onClick(() => {
              this.pageStack.pop()
            })
        }
      }

      Grid() {
        ForEach(this.dataSource, (item: string) => {
          GridItem() {
            Button('' + item, { type: ButtonType.Capsule })
              .fontSize(14)
              .width(75)
              .height(28)
              .fontColor(Color.Black)
              .fontWeight('regular')
              .borderRadius(56)
              .margin({ top: 16 })
              .backgroundColor('rgba(0, 0, 0, 0.05)')
              .onClick(() => {
                this.pageStack.clear()
              })
          }
        })
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
    }
    .width('100%')
    .margin({
      top: 16,
      bottom: 12,
    })
  }

  @Builder
  Count() {
    Column() {
      Row() {
        Text('区县')
          .fontColor(Color.Black)
          .margin({ left: 16 })
          .fontSize(14)
      }
      .align(Alignment.Start)
      .width('100%')

      Grid() {
        ForEach(this.countSource, (item: string) => {
          GridItem() {
            Button('' + item, { type: ButtonType.Capsule })
              .fontSize(14)
              .width(75)
              .height(28)
              .fontColor(Color.Black)
              .fontWeight('regular')
              .borderRadius(56)
              .margin({ top: 16 })
              .backgroundColor('rgba(0, 0, 0, 0.05)')
              .onClick(() => {
                this.pageStack.clear()
              })
          }
        })
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .margin({
        top: 5
      })
    }
    .width('100%')
    .margin({ top: 16 })
  }

  @Builder
  BottomNavigation(button: ButtonInfoModel) {
    Column({ space: 6 }) {
      Image(this.currentPageIndex === button.index ? button.selectImg : button.img)
        .objectFit(ImageFit.Contain)
        .width(24)
        .height(24)
      Text(button.title)
        .fontColor(this.currentPageIndex === button.index ? '#e92f4f' : Color.Black)
        .opacity(this.currentPageIndex === button.index ? StyleConstants.FULL_OPACITY : StyleConstants.SIXTY_OPACITY)
        .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
        .textAlign(TextAlign.Center)
        .fontSize($r('app.float.micro_font_size'))
    }
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM])
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.currentPageIndex = button.index
      this.pageStack.pop()
    })
  }

  build() {
    NavDestination() {

      Column() {
        this.Title()
        Scroll() {
          Column() {
            this.Mine()
            this.Count()
          }
        }

        Blank()

        Row() {
          this.BottomNavigation(buttonInfo[0])
          this.BottomNavigation(buttonInfo[1])
          this.BottomNavigation(buttonInfo[2])
          this.BottomNavigation(buttonInfo[3])
        }
        .width('100%')
        .height(70)
        .justifyContent(FlexAlign.SpaceBetween)
        .padding({
          left: 35,
          right: 35,
          bottom: 50
        })
      }
      .width('100%')
      .height('100%')
      .backgroundColor('rgba(241, 243, 245, 1)')
    }
    .hideTitleBar(true)
  }
}

export class ButtonInfoModel {
  index: number = 0;
  img: Resource = $r('app.media.startIcon');
  selectImg: Resource = $r('app.media.startIcon');
  title: Resource = $r('app.string.news');
}

const buttonInfo: ButtonInfoModel[] = [
  {
    index: 0,
    img: $r('app.media.ic_home_normal'),
    selectImg: $r('app.media.ic_home_focus'),
    title: $r('app.string.news')
  },
  {
    index: 1,
    img: $r('app.media.video'),
    selectImg: $r('app.media.ic_video'),
    title: $r('app.string.video')
  },
  {
    index: 2,
    img: $r('app.media.live'),
    selectImg: $r('app.media.ic_live'),
    title: $r('app.string.live')
  },
  {
    index: 3,
    img: $r('app.media.ic_personal_normal'),
    selectImg: $r('app.media.ic_personal_focus'),
    title: $r('app.string.personal')
  }
]