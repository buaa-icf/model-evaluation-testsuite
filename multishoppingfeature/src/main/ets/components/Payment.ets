import { HeaderBar } from './HeaderBar';
import { paymentService } from '@kit.PaymentKit';
import { common } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Builder
export function PaymentBuilder() {
  Payment();
}

@Component
export struct Payment {
  @Consume('pageInfo') pageInfos: NavPathStack;
  @State price: string = '';

  build() {
    NavDestination() {
      Column() {
        HeaderBar({
          title: '收银台',
          onBack: () => this.pageInfos.pop()
        });
        Divider();
        Column({ space: 16 }) {
          Text(`￥${this.price}.00`)
            .fontSize(28)
            .fontWeight(FontWeight.Bold);
          Row() {
            Text('请您在15分钟内完成支付').fontSize(12);
          }
          .padding(12)
          .borderRadius(20)
          .backgroundColor(Color.White);
        }
        .margin({ top: 50, bottom: 50 });

        Column({ space: 20 }) {
          Row() {
            Text('平台支付').fontSize(16);
          };

          Divider();
          Row() {
            Image($r('app.media.icon_pay')).height(40).width(40).margin(5);
            Text('华为支付').fontSize(16);
          }
          .onClick(() => {
            this.requestPaymentPromise();
          });
        }
        .width('80%')
        .backgroundColor(Color.White)
        .borderRadius(10)
        .alignItems(HorizontalAlign.Start)
        .padding(16);

      }
      .backgroundColor($r('app.color.page_background'))
      .height('100%')
      .padding({
        top: AppStorage.get('topAvoid') as number
      });
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
      this.price = context.pathInfo.param as string;
    });
  }

  requestPaymentPromise() {
    // use your own orderStr
    const orderStr =
      '{"app_id":"5765880207855661337","merc_no":"***","prepay_id":"xxx","timestamp":"1680259863114","noncestr":"1487b8a60ed9f9ecc0ba759fbec23f4f","sign":"****","auth_id":"***"}';
    paymentService.requestPayment(this.getUIContext().getHostContext() as common.UIAbilityContext, orderStr)
      .then(() => {
        // succeeded in paying
        console.info('succeeded in paying');
      })
      .catch((error: BusinessError) => {
        // failed to pay
        console.error(`failed to pay, error.code: ${error.code}, error.message: ${error.message}`);
      });
  }
}