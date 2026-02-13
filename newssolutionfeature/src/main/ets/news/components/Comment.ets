import { PreferenceModel } from '../../common/preferences/Preferences';
import { StyleConstants } from '../../common/constants/StyleConstants';
import dayjs from 'dayjs';

@Component
export struct Comment {
  @State message: string = 'Hello World';
  @StorageProp('userAccount') userAccount: string = '';
  @StorageProp('newsData') newsData: string[] = []
  perference = new PreferenceModel()
  @Consume('pageStack') pageStack: NavPathStack;

  dayjs(): string {
    let time: string = dayjs().format('YYYY-MM-DD HH:mm:ss')
    return time
  }

  @Builder
  Title() {
    Row({ space: 10 }) {
      Image($r('app.media.chevron_backward'))
        .width(42)
        .onClick(() => {
          this.pageStack.pop()
        })

      Text('评论列表')
        .fontSize(20)
        .fontWeight(700)
        .fontColor(Color.Black)
    }
    .margin({
      top: 48
    })
    .padding({
      left: 16,
    })
    .width('100%')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }

  @Builder
  AllComment() {
    List() {
      ForEach(this.newsData, (item: string) => {
        ListItem() {
          Row() {
            Image($r('app.media.ic_person'))
              .width(48)
              .height(48)
              .borderRadius('24vp')
              .margin({
                top: -10
              })

            Column({ space: 5 }) {
              Row() {
                Text(this.userAccount || '网民')
                  .fontSize(14)
                  .fontWeight(500)
                  .textAlign(TextAlign.Start)
              }
              .width(StyleConstants.FULL_WIDTH)
              .justifyContent(FlexAlign.Start)

              TextArea({ text: item || '这篇文章写得好' })
                .fontSize(14)
                .borderRadius(12)
                .backgroundColor(Color.Transparent)
                .padding({ left: 0 })

              Row() {
                Text('5分钟前')
                  .fontSize(12)
                  .fontWeight(400)
                  .fontColor('rgba(0, 0, 0, 0.4)')
                  .margin({
                    right: 16
                  })
                Text('南京')
                  .fontSize(12)
                  .fontWeight(400)
                  .fontColor('rgba(0, 0, 0, 0.4)')

                Blank()

                Row() {
                  Row() {
                    Image($r('app.media.ellipsis_message'))
                      .width(17)
                      .margin({
                        right: 10
                      })
                    Text('回复')
                      .fontSize(12)
                      .fontWeight(400)
                  }
                }
              }
              .width('100%')
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Start)
            .margin({
              left: 10
            })

          }
          .width('100%')
          .alignItems(VerticalAlign.Top)
          .margin({
            top: 20
          })
          .padding({
            left: 16,
            right: 16
          })
        }
      })
    }
    .margin({
      top: 8,
      bottom: 16
    })
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()

        Scroll() {
          this.AllComment()
        }
      }
      .width(StyleConstants.FULL_WIDTH)
    }
    .hideTitleBar(true)
  }
}
