import { StyleConstants } from '../../common';
import { QuitLoginDialog } from '../viewmodel/QuitLoginDialog';

@Component
export struct Personal {
  @State message: string = 'Hello World';
  @State name: string = '177****4565'
  @StorageProp('userAccount') userAccount: string = '';
  @State score: string = '20'
  @Consume('pageStack') pageStack: NavPathStack;
  dialog: CustomDialogController = new CustomDialogController({
    builder: QuitLoginDialog({
      cancel: () => {
        this.onCancel()
      },
      confirm: () => {
        this.onConfirm()
      },
    }),
    cancel: this.onCancel,
    autoCancel: true,
    gridCount: 4,
    customStyle: false,
    alignment: DialogAlignment.Bottom
  })

  onCancel() {
    this.dialog?.close()
  }

  onConfirm() {
    AppStorage.set<string>('userAccount', '');
    this.pageStack.pushPathByName('LoginPage', null)
  }

  @Builder
  Avatar() {
    Row() {
      Row() {
        Image($r('app.media.ic_person'))
          .width($r('app.float.icon_person_size'))
          .height($r('app.float.icon_person_size'))
          .borderRadius($r('app.float.vp_twenty_four'))
          .margin({
            left: 16,
            right: 16
          })

        Column() {
          Text(this.userAccount || '登录/注册')
            .fontSize(18)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Medium)
            .margin({ bottom: '4vp' })
            .textAlign(TextAlign.Start)
            .onClick(() => {
              if (!this.userAccount) {
                this.pageStack.pushPathByName('LoginPage', null)
              }
            })

          Row() {
            Text('积分')
              .fontSize(14)
              .borderRadius(25)
              .fontColor('rgba(255, 255, 255, 0.6)')
              .fontWeight(FontWeight.Regular)

            Text(this.score)
              .fontSize(14)
              .fontColor(Color.White)
              .fontWeight(FontWeight.Medium)
              .margin({
                left: 10
              })
          }
        }
        .alignItems(HorizontalAlign.Start)
      }
      .height($r('app.float.icon_person_size'))
      .justifyContent(FlexAlign.Start)

    }
    .height($r('app.float.avatar_height'))
    .width('95%')
    .margin({
      top: 30,
      bottom: -10
    })
    .justifyContent(FlexAlign.SpaceBetween)
  }

  @Builder
  CommonFunctions() {
    Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center }) {
      Flex({
        justifyContent: FlexAlign.SpaceAround,
        alignItems: ItemAlign.Center,
        direction: FlexDirection.Row
      }) {
        Column({ space: 5 }) {
          Image($r('app.media.ic_add'))
            .objectFit(ImageFit.Fill)
            .width(24)
            .height(24)
            .margin({ bottom: 4 })
          Text('订阅')
            .fontWeight(600)
            .fontSize(14)
        }

        Column({ space: 5 }) {
          Image($r('app.media.ic_history'))
            .objectFit(ImageFit.Fill)
            .width(24)
            .height(24)
            .margin({ bottom: 4 })
          Text('历史')
            .fontWeight(600)
            .fontSize(14)
        }

        Column({ space: 5 }) {
          Image($r('app.media.ic_comment'))
            .objectFit(ImageFit.Fill)
            .width(24)
            .height(24)
            .margin({ bottom: 4 })
          Text('评论')
            .fontWeight(600)
            .fontSize(14)
        }
        .onClick(() => {
          this.pageStack.pushPathByName('MyComment', null)
        })

        Column({ space: 5 }) {
          Image($r('app.media.ic_collect'))
            .objectFit(ImageFit.Fill)
            .width(24)
            .height(24)
            .margin({ bottom: 4 })
          Text('收藏')
            .fontWeight(600)
            .fontSize(14)
        }
      }
      .width(StyleConstants.FULL_WIDTH)
      .height('60vp')
    }
    .height(80)
    .padding('12vp')
    .margin({ left: 16, right: 16 })
    .backgroundColor(Color.White)
    .borderRadius($r('sys.float.account_list_corner_radius'))
  }

  @Builder
  More() {
    Flex({
      justifyContent: FlexAlign.SpaceBetween,
      alignItems: ItemAlign.Center,
      direction: FlexDirection.Row
    }) {
      Row() {
        Text('我要发声')
      }
      .height('50vp')
      .width('46%')
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#ff66ecd2')
      .borderRadius('6')

      Row() {
        Text('我要报料')
      }
      .height('50vp')
      .width('46%')
      .justifyContent(FlexAlign.Center)
      .align(Alignment.Center)
      .backgroundColor('#fff3b568')
      .borderRadius('6')
    }
    .height('140vp')
    .margin({ left: '6vp', right: '6vp' })

  }

  @Builder
  MoreFunction() {
    Text('更多功能')
      .fontSize(20)
      .fontWeight(FontWeight.Medium)
      .fontFamily('鸿蒙黑体 2024 Light')
      .margin({
        left: 16,
        top: 30
      })

    Column() {
      List() {
        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.ic_activity'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('活动')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }

        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.service'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('服务')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }

        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.ic_feedback'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('反馈')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }

        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.ic_message'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('消息')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }

        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.ic_customer_service'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('客服')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }

        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.ic_about'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('关于')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }

        ListItem() {
          Row() {
            Row() {
              Image($r('app.media.ic_set'))
                .width(16)
                .height(16)
                .margin({
                  right: 8
                })
              Text('设置')
                .fontSize(14)
            }

            Blank()
            Image($r('app.media.novel_page_ad_arrow'))
              .width('16')
          }
          .width('100%')
          .padding({
            top: 15,
            bottom: 15
          })
        }
      }
      .scrollBar(BarState.Off)
      .divider({
        strokeWidth: 0.5
      })
    }
    .padding({
      left: 16,
      right: 16,
      top: 5,
      bottom: 5
    })
    .margin({
      left: 16,
      right: 16,
      top: 10
    })
    .backgroundColor(Color.White)
    .borderRadius(8)
  }

  build() {
    Stack({ alignContent: Alignment.Top }) {
      Text()
        .width(StyleConstants.FULL_WIDTH)
        .height(168)
        .backgroundColor('#E84026')
      Flex({ direction: FlexDirection.Column }) {
        this.Avatar()
        this.CommonFunctions()
        this.MoreFunction()

        Button('退出登录', { type: ButtonType.Capsule })
          .width('90%')
          .height(40)
          .fontSize(16)
          .margin({
            left: 16,
            right: 16,
            top: 90
          })
          .fontWeight(FontWeight.Medium)
          .backgroundColor('#E84026')
          .onClick(() => {
            this.dialog.open()
          })
      }
      .width('100%')
      .margin('8vp')
    }
    .width('100%')
  }
}
