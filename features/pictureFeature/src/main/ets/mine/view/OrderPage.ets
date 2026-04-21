/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { ORDER_DATA } from '../mock/OrderData';
import { Order, Status } from '../viewmodel/order';

@Builder
export function OrderPageBuilder(name: string, param: Object) {
  OrderPage();
}

@Component
export struct OrderPage {
  @Consume('pageRouter') pageRouter: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('app.media.back'))
            .width('40lpx')
            .height('40lpx')
            .onClick(() => {
              this.pageRouter.pop();
            });

          Text('订单')
            .fontColor('rgba(0,0,0,0.9)')
            .fontSize(18)
            .fontFamily('HarmonyHeiTi')
            .fontWeight(FontWeight.Bold)
            .margin({ left: 8 });
        }
        .width('100%')
        .height('56lpx')
        .padding({ left: 16 });

        Column() {
          List() {
            ForEach(ORDER_DATA, (item: Order) => {
              ListItem() {
                RelativeContainer() {
                  Flex({ justifyContent: FlexAlign.SpaceBetween }) {
                    Text(`下单时间：${item.time}`)
                      .fontFamily('HarmonyHeiTi')
                      .fontSize(12)
                      .fontWeight(400)
                      .fontColor('rgba(0,0,0,0.6)')
                      .lineHeight(16)
                      .margin({ top: '16lpx', left: '16lpx' });

                    Text(`${item.status}`)
                      .fontFamily('HarmonyHeiTi')
                      .fontSize(12)
                      .fontWeight(400)
                      .fontColor('#E84026')
                      .lineHeight(16)
                      .margin({ top: '16lpx', right: '16lpx' });

                  }
                  .width('328lpx')
                  .align(Alignment.Center)
                  .alignRules({
                    top: { anchor: '__container__', align: VerticalAlign.Top },
                    left: { anchor: '__container__', align: HorizontalAlign.Start }
                  });

                  Divider()
                    .width('296lpx')
                    .height('1lpx')
                    .color('rgba(0,0,0,0.05)')
                    .alignRules({
                      top: { anchor: '__container__', align: VerticalAlign.Top },
                      left: { anchor: '__container__', align: HorizontalAlign.Start }
                    })
                    .margin({ top: '47lpx', left: '16lpx' });

                  RelativeContainer() {
                    Image($r(`${item.pictureUrl}`))
                      .width('42lpx')
                      .height('54lpx')
                      .alignRules({
                        top: { anchor: '__container__', align: VerticalAlign.Top },
                        left: { anchor: '__container__', align: HorizontalAlign.Start }
                      })
                      .id('pic')
                      .margin({ top: '64lpx', left: '16lpx' });

                    Text(`${item.type}`)
                      .lineHeight(20)
                      .fontColor('rgba(0,0,0,0.9)')
                      .fontFamily('HarmonyHeiTi')
                      .fontWeight('SemiBold')
                      .fontSize(14)
                      .alignRules({
                        top: { anchor: '__container__', align: VerticalAlign.Top },
                        left: { anchor: 'pic', align: HorizontalAlign.End }
                      })
                      .margin({ top: '70lpx', left: '10lpx' });

                    Text(`${item.pictureSize}`)
                      .lineHeight(16)
                      .fontColor('rgba(0,0,0,0.4)')
                      .fontFamily('HarmonyHeiTi')
                      .fontWeight(400)
                      .fontSize(12)
                      .alignRules({
                        top: { anchor: '__container__', align: VerticalAlign.Top },
                        left: { anchor: 'pic', align: HorizontalAlign.End }
                      })
                      .margin({ top: '96lpx', left: '10lpx' });

                    Text(`¥ ${item.price}`)
                      .fontFamily('HarmonyHeiTi')
                      .fontWeight('SemiBold')
                      .fontSize(14)
                      .lineHeight(20)
                      .fontColor('rgba(0,0,0,0.9)')
                      .alignRules({
                        top: { anchor: '__container__', align: VerticalAlign.Top },
                        left: { anchor: '__container__', align: HorizontalAlign.Start }
                      })
                      .margin({ top: '70lpx', left: '271lpx' });

                    if (item.status === Status.Unpaid) {
                      Row() {
                        Button('取消订单')
                          .width('88lpx')
                          .height('28lpx')
                          .borderRadius(30)
                          .fontSize(12)
                          .fontColor('rgba(0,0,0,0.9)')
                          .backgroundColor('rgba(0,0,0,0.05)');

                        Button('立即支付')
                          .width('88lpx')
                          .height('28lpx')
                          .borderRadius(30)
                          .fontSize(12)
                          .fontColor('rgba(255,255,255,1)')
                          .backgroundColor('rgba(10,89,247,1)')
                          .margin({ left: '16lpx' });
                      }
                      .alignRules({
                        top: { anchor: '__container__', align: VerticalAlign.Top },
                        left: { anchor: '__container__', align: HorizontalAlign.Start }
                      })
                      .margin({ top: '134lpx', left: '120lpx' });
                    }
                  };
                }
                .backgroundColor($r('sys.color.white'))
                .height('178lpx')
                .borderRadius(8)
                .width('328lpx')
                .margin({ top: '16lpx', left: '16lpx', right: '16lpx' });
              };
            });
          }
          .height('95%')
          .width('100%');

        }
        .width('100%')
        .height('100%');
      };
    }
    .hideTitleBar(true)
    .padding({ top: 40, bottom: 40 })
    .backgroundColor('#f1f3f5ff');
  }
}