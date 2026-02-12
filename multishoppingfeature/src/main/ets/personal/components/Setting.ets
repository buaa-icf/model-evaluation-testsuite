@Builder
export function SettingBuilder() {
  Setting();
}

@Preview
@Component
export struct Setting {
  @Consume('pageInfo') pageInfo: NavPathStack;
  infoMenus: string[] = ['收货地址', '隐私声明', '关于'];
  loginMenus: string[] = ['切换账号', '退出登录'];

  build() {
    NavDestination() {
      Column() {
        ForEach(this.infoMenus, (item: string, index: number) => {
          Flex({ justifyContent: FlexAlign.SpaceBetween }) {
            Text(item);
            Image($r('app.media.ic_right_arrow'))
              .height($r('app.float.vp_sixteen'))
              .width($r('app.float.vp_eight'));
          }
          .padding({
            top: 10,
            bottom: 10,
            left: 16,
            right: 16
          })
          .backgroundColor(Color.White)
          .width('100%')
          .onClick(() => {
            if (index === 0) {
              this.pageInfo.pushPathByName('ShippingAddress', null);
            }
          });

          if (index !== this.infoMenus.length - 1) {
            Divider()
              .backgroundColor($r('app.color.page_background'));
          }
        });

        ForEach(this.loginMenus, (item: string) => {
          Row() {
            Text(item);
          }
          .padding({ top: 10, bottom: 10, left: '40%' })
          .margin({ top: 10 })
          .backgroundColor(Color.White)
          .width('100%');

        });
      }
      .backgroundColor($r('app.color.page_background'));
    }
    .title('设置')
    .padding({ top: AppStorage.get<string>('topAvoid') || 0 })
    .backgroundColor($r('app.color.page_background'));
  }
}