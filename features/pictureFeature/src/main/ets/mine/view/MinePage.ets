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

import { ListItem, PathName } from '../viewmodel/ListItem';
import { TOTAL_INFO } from '../mock/ListData';

@Builder
export function MinePageBuilder(name: string, param: Object) {
  MinePage();
}

@Component
export struct MinePage {
  //   子页面拿到页面栈
  @Consume('pageRouter') pageRouter: NavPathStack;

  build() {
    NavDestination() {
      Stack() {
        Column() {
          RelativeContainer() {
            Row() {
              Image($r('app.media.avatar'));
            }
            .justifyContent(FlexAlign.Center)
            .width('48lpx')
            .height('48lpx')
            .alignRules({
              top: { anchor: '__container__', align: VerticalAlign.Top },
              left: { anchor: '__container__', align: HorizontalAlign.Start }
            })
            .margin({ top: '44lpx', left: '24lpx' })
            .id('row1');

            Row() {
              Text('Hi~')
                .width('37lpx')
                .height('24lpx')
                .fontSize(18)
                .fontColor($r('sys.color.white'));

            }
            .justifyContent(FlexAlign.Center)
            .alignRules({
              top: { anchor: '__container__', align: VerticalAlign.Top },
              left: { anchor: 'row1', align: HorizontalAlign.End }
            })
            .margin({ top: '44lpx', left: '16lpx' })
            .id('row2');

            Row() {
              Text('点击头像登录')
                .width('72lpx')
                .height('16lpx')
                .fontSize(12)
                .fontColor($r('sys.color.white'));

            }
            .justifyContent(FlexAlign.Center)
            .alignRules({
              top: { anchor: 'row2', align: VerticalAlign.Bottom },
              left: { anchor: 'row1', align: HorizontalAlign.End }
            })
            .margin({ top: '8lpx', left: '16lpx' })
            .id('row3');

            Row() {
              Image($r('app.media.right'));
            }
            .justifyContent(FlexAlign.Center)
            .width('12lpx')
            .height('12lpx')
            .alignRules({
              top: { anchor: '__container__', align: VerticalAlign.Top },
              right: { anchor: '__container__', align: HorizontalAlign.End }
            })
            .margin({ top: '62lpx', right: '19.5lpx' })
            .id('row4');

          }
          .backgroundColor('#0A59F7')
          .linearGradient({
            colors: [
              [0x0A59F7, 0.0],
              [0x4986FF, 1.0]
            ]
          })
          .width('100%')
          .height('140lpx');

          Column() {
            List() {
              ForEach(TOTAL_INFO, (item: ListItem, index: number) => {
                ListItem() {
                  Row() {
                    Image($r(item.iconUrl))
                      .width('16lpx')
                      .height('16lpx')
                      .margin({ top: '14lpx', bottom: '14lpx', right: '8lpx' });
                    Text(item.name)
                      .fontSize(14)
                      .lineHeight(20)
                      .fontColor($r('sys.color.black'))
                      .margin({ top: '12lpx', bottom: '12lpx' });
                    Image($r('app.media.right'))
                      .width('13lpx')
                      .height('13lpx')
                      .position({ top: '15.5lpx', bottom: '15.5lpx', right: '20.67lpx' });
                  }
                  .width('312lpx')
                  .height('44lpx')
                  .margin({ left: '16lpx', right: '16lpx' });
                }
                .backgroundColor(Color.White)
                .onClick(() => {
                  if (item.name === PathName.ORDER) {
                    this.pageRouter.pushPathByName('OrderPage', null);
                  }
                });
              });
            }
            .divider({
              strokeWidth: 0.5,
              startMargin: 16,
              endMargin: 16,
              color: 'rgba(0, 0, 0, 0.05)'
            })
            .margin({ top: '48lpx' })
            .width('328lpx')
            .border({ width: '2px', color: '#FFFFFF' })
            .borderRadius(8)
            .backgroundColor('rgba(255,255,255,1)');
          }
          .width('100%')
          .height('640lpx')
          .backgroundColor('#F1F3F5')
          .position({ top: '140lpx' });
        };

        RelativeContainer() {
          Row() {
            Image($r('app.media.vip_icon'))
              .width('20lpx')
              .height('20lpx')
              .margin({ right: '6lpx' });
            Text('会员中心')
              .width('56lpx')
              .height('20lpx')
              .fontColor($r('sys.color.black'))
              .fontSize(14)
              .lineHeight(20);
          }
          .justifyContent(FlexAlign.Center)
          .width('15.8lpx')
          .height('13,29lpx')
          .alignRules({
            top: { anchor: '__container__', align: VerticalAlign.Top },
            left: { anchor: '__container__', align: HorizontalAlign.Start }
          })
          .margin({ left: '15lpx', top: '12lpx' })
          .id('row1');

          Row() {
            Text('开通会员享受众多特权')
              .width('120lpx')
              .height('16lpx')
              .fontColor($r('sys.color.black'))
              .fontSize(12)
              .lineHeight(16);
          }
          .alignRules({
            top: { anchor: 'row1', align: VerticalAlign.Bottom },
            left: { anchor: '__container__', align: HorizontalAlign.Start }
          })
          .margin({ left: '16lpx', top: '6lpx' });

          Row() {
            Button('立即前往')
              .width('80lpx')
              .height('28lpx')
              .fontSize(12)
              .fontColor($r('sys.color.black'))
              .backgroundColor('rgba(0, 0, 0, 0.05)')
              .borderRadius(17);
          }
          .alignRules({
            top: { anchor: '__container__', align: VerticalAlign.Top },
            right: { anchor: '__container__', align: HorizontalAlign.End }
          })
          .margin({ top: '18lpx', right: '16lpx' });

        }
        .width('328lpx')
        .height('64lpx')
        .position({ top: '108lpx', left: '16lpx', right: '16lpx' })
        .backgroundColor($r('sys.color.white'))
        .borderRadius(8);
      };
    }
    .backgroundColor('#0A59F7')
    .hideTitleBar(true)
    .padding({
      top: 40, bottom: 20
    });
  }
}
