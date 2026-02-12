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

import { BusinessInfo } from '../common/HomeConstants';

@Component
export struct BookPage {
  scroller: Scroller = new Scroller();
  private mainBusinessList: BusinessInfo[] = [
    new BusinessInfo($r('app.media.star2'), $r('app.string.home_details')),
    new BusinessInfo($r('app.media.star2'), $r('app.string.home_transfers')),
    new BusinessInfo($r('app.media.star2'), $r('app.string.home_loans'))
  ];

  build() {
    Column() {
      Scroll() {
        Column() {
          Scroll() {
            this.buildMainBusiness();
          };
        }
        .backgroundColor($r('app.color.sixty_percent_white'));
      };
    };
  }

  @Builder
  buildMainBusiness() {
    Scroll() {
      Row() {
        Button() {
          Row() {
            Image($r('app.media.star1'))
              .width('56px')
              .height('56px')
              .margin({ left: '56px', right: '21px' });
            Text($r('app.string.home_account'))
              .fontSize('49px')
              .fontColor(Color.White)
              .margin({ right: '56px' });
          }
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });
        }
        .borderRadius('73px')
        .width('308px')
        .height('126px')
        .margin({ right: '28px' });

        ForEach(this.mainBusinessList, (item: BusinessInfo) => {
          Button() {
            Row() {
              Image(item.icon)
                .width('56px')
                .height('56px')
                .margin({ left: '56px', right: '21px' });
              Text(item.text)
                .fontSize('49px')
                .fontColor(Color.Black)
                .margin({ right: '56px' });
            }
            .onClick(() => {
              this.getUIContext().getPromptAction().showToast({
                message: '可自行添加模板',
                duration: AppStorage.get('dialogTime')
              });
            });
          }
          .borderRadius('73px')
          .width('287px')
          .height('126px')
          .margin({ right: '28px' })
          .backgroundColor('#E5E5E5');
        }, (item: BusinessInfo, index: number) => index + JSON.stringify(item));
      }
      .justifyContent(FlexAlign.SpaceAround)
      .padding({ top: '33px', bottom: '36px', left: '56px' })
      .backgroundColor($r('app.color.start_window_background'));
    }
    .scrollable(ScrollDirection.Horizontal)
    .scrollBar(BarState.Off);
  }
}