import { PreferenceModel } from '../../common/preferences/Preferences';

@Component
export struct MyComment {
  @State message: string = 'Hello World';
  @State time: string = '2小时前'
  @StorageProp('newsData') newsData: string[] = ['文章分析的很好，点赞！', '文章分析的很好，点赞！'];
  preference = new PreferenceModel()
  @Consume('pageStack') pageStack: NavPathStack;

  @Builder
  Title() {
    Row({ space: 12 }) {
      Image($r('app.media.chevron_backward'))
        .width(42)
        .margin({
          left: 16,
          top: 48,
          bottom: 18
        })
        .onClick(() => {
          this.pageStack.pop()
        })
      Text('我的评论')
        .margin({
          top: 48,
          bottom: 18
        })
        .fontColor(Color.Black)
        .fontSize(20)
        .fontWeight(700)
    }
    .width('100%')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }

  @Builder
  Comment(item: string) {
    Column() {
      Row() {
        Text(item || '这篇文章写得好，点赞！')
      }
      .width('100%')
      .justifyContent(FlexAlign.Start)
      .margin({ bottom: 10 })

      Row() {
        Text('【新闻】')
          .margin({
            left: 4
          })
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
        Text('新闻标题')
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')
      .margin({
        bottom: 16
      })

      Row() {
        Text(this.time).fontSize(12).fontWeight(FontWeight.Regular).fontColor(Color.Gray)
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')
      .margin({ bottom: 16 })

      Divider().strokeWidth(1)
    }
    .margin({ left: 16, top: 16, right: 16 })
  }

  @Builder
  Comments() {
    List() {
      ForEach(this.newsData, (item: string) => {
        ListItem() {
          this.Comment(item)
        }
      })
    }
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        Scroll() {
          this.Comments()
        }
      }
      .width('100%')
    }
    .hideTitleBar(true)
  }
}
