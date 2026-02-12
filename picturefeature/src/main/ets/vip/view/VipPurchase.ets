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

import { PaidPackageItem } from '../viewmodel/VipPurchase';
import { advertDescriptionData, paidPackageData } from '../mock/VipPurchaseData';
import { paymentService } from '@kit.PaymentKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { common } from '@kit.AbilityKit';
import Logger from '../../common/utils/Logger';

@Builder
export function VipPurchaseBuilder(name: string, param: Object) {
  VipPurchase();
}

@Component
export struct VipPurchase {
  @State heightSize: string = '75%';
  @State currentTitle: string = '月度会员';
  @Consume('pageRouter') pageRouter: NavPathStack;
  private advertDescriptionData: string[] = advertDescriptionData;
  private paidPackageData: PaidPackageItem[] = paidPackageData;
  context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;

  @Styles
  clickEffectStyle() {
    .transition(TransitionEffect.OPACITY.animation({ duration: 300, curve: Curve.Friction }))
    .onClick(() => {
      this.getUIContext().animateTo({
        duration: 300,
        curve: Curve.Friction,
        onFinish: () => {
          this.pageRouter.pop();
        }
      }, () => {
        this.heightSize = '0%';
      });
    });
  }

  @Builder
  advertDescription(text: string, index: number) {
    Column({ space: 8 }) {
      Image($r(`app.media.vip_${index + 1}`))
        .width(76)
        .height(56);
    }
    .borderRadius(8)
    .shadow({
      radius: this.getUIContext().vp2px(10),
      color: '#0000001a',
      offsetY: this.getUIContext().vp2px(4),
      type: ShadowType.BLUR
    });
  }

  @Builder
  paidPackage(data: PaidPackageItem) {
    Column({ space: 4 }) {
      Text(data.title)
        .fontSize(14)
        .margin({ bottom: 12 });
      Text() {
        Span('￥');
        Span(data.discount)
          .fontSize(24);
      }
      .fontWeight(FontWeight.Bold);

      Text() {
        Span('￥')
          .fontSize(12);
        Span(data.price)
          .fontSize(16);
      }
      .decoration({
        type: TextDecorationType.LineThrough,
        color: Color.Gray
      })
      .fontColor(this.currentTitle === data.title ? '#0a59f7' : Color.Gray)
      .visibility(data.isHidePrice ? Visibility.Hidden : Visibility.Visible);
    }
    .margin(8)
    .width(100)
    .height(120)
    .borderRadius(8)
    .justifyContent(FlexAlign.Center)
    .backgroundColor(this.currentTitle === data.title ? '#f3f7ff' : Color.White)
    .borderWidth(this.currentTitle === data.title ? 2 : 1)
    .borderColor(this.currentTitle === data.title ? '#0a59f7' : '#ffd0d0d0');
  }

  build() {
    NavDestination() {
      RelativeContainer() {
        Column({ space: 16 }) {
          Stack({ alignContent: Alignment.Bottom }) {
            Stack({ alignContent: Alignment.TopEnd }) {
              Image($r('app.media.ad_bg'))
                .width('100%')
                .height(240)
                .borderRadius({ topLeft: 24, topRight: 24 });
              Image($r('app.media.ic_cancel'))
                .width(32)
                .height(32)
                .margin({ top: 24, right: 24 })
                .clickEffectStyle();
            };

            List() {
              ForEach(this.advertDescriptionData, (item: string, index) => {
                ListItem() {
                  this.advertDescription(item, index);
                }
                .margin(8);
              });
            }
            .offset({ y: 28 })
            .height(70)
            .listDirection(Axis.Horizontal);
          };

          List() {
            ForEach(this.paidPackageData, (item: PaidPackageItem) => {
              ListItem() {
                this.paidPackage(item);
              }
              .onClick(() => {
                this.currentTitle = item.title;
              });
            });
          }
          .margin({ top: 24 })
          .listDirection(Axis.Horizontal)
          .height(136);

          Row({ space: 4 }) {
            Toggle({ type: ToggleType.Checkbox, isOn: false });
            Text() {
              Span('开通前请阅读');
              Span('《会员协议》')
                .fontColor('#0a59f7');
              Span('（含自动续费条款），免费试用7天后，每30天￥15自动续费，可随时取消。');
            }
            .fontColor('#ff8d8d8d')
            .fontSize(12)
            .layoutWeight(1);
          }
          .width('100%')
          .height(48)
          .padding({ left: 16, right: 16 });

          Button({ type: ButtonType.Normal }) {
            Text('立即订阅')
              .fontSize(14)
              .fontColor(Color.White);
          }
          .height(36)
          .width('90%')
          .padding(8)
          .borderRadius(16)
          .onClick(() => {
            this.invokePayment();
          });
        }
        .id('vipAdvert')
        .width('100%')
        .height(this.heightSize)
        .backgroundColor(Color.White)
        .justifyContent(FlexAlign.Start)
        .borderRadius({ topLeft: 24, topRight: 24 })
        .alignRules({
          bottom: { anchor: '__container__', align: VerticalAlign.Bottom },
        })
        .transition(
          TransitionEffect.move(TransitionEdge.BOTTOM)
            .animation({
              duration: 500,
              curve: Curve.Friction
            })
        );
      };
    }
    .mode(NavDestinationMode.DIALOG)
    .hideTitleBar(true)
    .backgroundColor('#22000000');
  }

  invokePayment() {
    // use your own orderStr
    const orderStr =
      '{"app_id":"***","merc_no":"***","prepay_id":"xxx","timestamp":"1680259863114","noncestr":"1487b8a60ed9f9ecc0ba759fbec23f4f","sign":"****","auth_id":"***"}';
    paymentService.requestPayment(this.context, orderStr)
      .then(() => {
        // succeeded in paying
        Logger.info('succeeded in paying');
      })
      .catch((error: BusinessError) => {
        // failed to pay
        Logger.error(`failed to pay, error.code: ${error.code}, error.message: ${error.message}`);
      });
  }
}