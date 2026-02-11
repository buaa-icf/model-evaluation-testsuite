import { PersonInfo } from '../viewmodel/OrderModel';

@Builder
export function ShippingAddressBuilder() {
  ShippingAddress()
}

// 管理收货地址
@Component
export struct ShippingAddress {
  @State addressInfos: PersonInfo[] = []
  @Consume('pageInfo') pageInfo: NavPathStack;

  aboutToAppear(): void {
    this.addressInfos = AppStorage.get<PersonInfo[]>('addressInfos') || []
  }

  build() {
    NavDestination() {
      Column() {
        if (this.addressInfos.length > 0) {
          Column({ space: 20 }) {
            ForEach(this.addressInfos, (item: PersonInfo, index: number) => {
              Column() {
                Row() {
                  Text(item.name)
                    .fontSize($r('app.float.middle_font_size'))
                    .margin({ right: $r('app.float.vp_twelve') })
                    .fontColor(Color.Black)
                  Text(item.phone)
                    .fontSize($r('app.float.middle_font_size'))
                    .fontColor($r('app.color.sixty_alpha_black'))
                }
                .margin({ bottom: $r('app.float.vp_eight') })

                Text(`${item.region} ${item.stressAddress}`)
                  .fontSize($r('app.float.small_font_size'))
                  .fontColor($r('app.color.sixty_alpha_black'))
              }
              .alignItems(HorizontalAlign.Start)
            })
          }
          .alignItems(HorizontalAlign.Start)
          .alignSelf(ItemAlign.Start)
          .margin(10)

        } else {
          Column() {
            Text('您没有收货地址')
              .fontColor($r('app.color.sixty_alpha_black'))
          }
          .justifyContent(FlexAlign.Center)
          .height('78%')
        }
        Blank()
        Button('添加收货地址')
          .width('80%')
          .onClick(() => {
            this.pageInfo.pushPath({
              name: 'AddressFormPage', param: null, onPop: (popInfo: PopInfo) => {
                this.addressInfos.push(popInfo.result as PersonInfo)
              }
            })
          })
      }
      .height('100%')
    }
    .title('管理收货地址')
    .padding({ top: AppStorage.get<string>('topAvoid') || 0, bottom: AppStorage.get<string>('bottomAvoid') || 0 })
  }
}