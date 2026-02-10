import router from '@ohos.router';

@Entry
@Component
struct Index {
  @State message: string = 'travelsolution';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('travelsolutionfeatureTitle')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          top: { anchor: '__container__', align: VerticalAlign.Top },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .margin({ top: 100 })

      Button('返回主页')
        .id('BackButton')
        .width('60%')
        .height(50)
        .onClick(() => {
          router.back();
        })
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }
    .height('100%')
    .width('100%')
    .backgroundColor(Color.White)
  }
}
