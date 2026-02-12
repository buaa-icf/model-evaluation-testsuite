/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import HomeViewModel, { BusinessInfo, NavInfo } from '../common/HomeConstants';
import call from '@ohos.telephony.call';
import { BusinessError } from '@ohos.base';

@Component
export struct InformationPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State phone: number = 123;
  @State name: string = '名字';
  @State params: NavInfo = new NavInfo(123, '');

  build() {
    NavDestination() {
      Row() {
        Column() {
          Column() {

            Image($r('app.media.team'))
              .width(50)
              .height(50);
            Text(this.name)
              .fontColor(Color.White);
            Text('SD156345')
              .fontColor(Color.White)
              .margin({ bottom: 10 });

            this.buildMainBusiness();
          }

          .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM]);

          Column() {
            Row() {
              Column() {
                Row() {
                  Text($r('app.string.home_first'));
                }
                .width('100%');

                Row() {
                  Text($r('app.string.home_second'))
                    .textStyle();
                }
                .width('100%');
              };
            }
            .width('100%')
            .backgroundColor($r('app.color.start_window_background'))
            .padding({ top: 5, right: 10, left: 10 });

            Column() {
              Row() {
                Column() {
                  Text('+86-' + this.phone)
                    .fontColor($r('app.color.tab_choose_image'))
                    .width('100%')
                    .textAlign(TextAlign.Start);

                  Text('手机')
                    .textStyle()
                    .width('100%')
                    .textAlign(TextAlign.Start);
                };

                Blank();
                Image($r('app.media.phone'))
                  .width(20);
              }.rowStyle()
              .width('100%')
              .backgroundColor($r('app.color.start_window_background'));

              Divider().strokeWidth(0.5).color($r('app.color.sixty_percent_white'));
              Row() {
                Column() {
                  Text('888888@huawei.com')
                    .fontColor($r('app.color.tab_choose_image'))
                    .width('100%')
                    .textAlign(TextAlign.Start);
                  Text('邮箱')
                    .textStyle()
                    .width('100%')
                    .textAlign(TextAlign.Start);
                };

                Blank();
                Image($r('app.media.email'))
                  .width(20);
              }.rowStyle()
              .width('100%')
              .backgroundColor($r('app.color.start_window_background'));

            }
            .columnStyle();

            Row() {
              Column() {
                Row() {
                  Text($r('app.string.home_first_1'));
                }
                .width('100%');

                Row() {
                  Text($r('app.string.home_second_1'))
                    .textStyle();
                }
                .width('100%');
              };
            }
            .width('100%')
            .rowStyle()
            .backgroundColor($r('app.color.start_window_background'));

            Row() {
              Column() {
                Row() {
                  Text($r('app.string.home_first_2'));
                }
                .width('100%');

                Row() {
                  Text($r('app.string.home_second_2'))
                    .textStyle();
                }
                .width('100%');
              };
            }
            .width('100%')
            .rowStyle()
            .backgroundColor($r('app.color.start_window_background'));

            Row() {
              Text($r('app.string.home_first_3'));
              Blank();
              Image($r('app.media.back_'))
                .width(20)
                .height(10);
            }
            .width('100%')
            .rowStyle()
            .backgroundColor($r('app.color.start_window_background'));

            Row() {
              Text($r('app.string.home_first_4'));
              Blank();
              Image($r('app.media.back_'))
                .width(20)
                .height(10);
            }
            .width('100%')
            .rowStyle()
            .backgroundColor($r('app.color.start_window_background'));
          };
        }

        .width('100%')
        .height('100%');
      }

      .height('100%');

    }
    .onReady((ctx: NavDestinationContext) => {
      try {
        this.params = (ctx?.pathInfo?.param as NavInfo);
        this.phone = JSON.parse(this.params.name).phone;
        this.name = JSON.parse(this.params.name).name;
      } catch (e) {
      }
    })
    .backgroundImage($r('app.media.ic_background'))
    .backgroundImageSize({
      width: '1260px',
      height: '840px'
    })
    .backgroundColor('#F1F3F5')
    .backButtonIcon($r('app.media.back_11'));

  }

  @Builder
  buildMainBusiness() {
    Row() {
      ForEach(HomeViewModel.getMainBusinessBuild(), (item: BusinessInfo, index: number) => {
        Column() {
          Image(item.icon)
            .width(24)
            .height(24)
            .margin({ bottom: 3 });
          Text(item.text)
            .fontSize(14)
            .fontColor(Color.White);
        }
        .onClick(() => {
          if (index === 1) {
            call.makeCall((this.phone).toString(), (err: BusinessError) => {
            });
          } else {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          }
        });
      }, (item: BusinessInfo, index: number) => index + JSON.stringify(item));
    }
    .justifyContent(FlexAlign.SpaceEvenly)
    .margin({ top: 10 })
    .padding({ top: 5, bottom: 5 })
    .width('100%')
    .backgroundColor($r('app.color.liabilities_title'));
  }
}

@Extend(Row)
function rowStyle() {
  .margin({ top: 5, bottom: 5 })
  .padding({
    top: 5,
    right: 30,
    bottom: 5,
    left: 10
  });
}

@Extend(Column)
function columnStyle() {
  .margin({ top: 5, bottom: 5 });
}

@Extend(Text)
function textStyle() {
  .fontColor($r('app.color.tab_un_image'))
  .fontSize(12);
}
