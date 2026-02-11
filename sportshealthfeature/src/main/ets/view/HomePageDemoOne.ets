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

@Component
export struct HomePageDemoOne {
  @Consume('pageStack') pageStack: NavPathStack;

  build() {
    Stack() {
      Column() {
        Stack() {
          Image($r('app.media.img_3'))
            .width('100%')
            .margin({ left: 40 });
          Row()
            .width(50)
            .height(50)
            .backgroundColor(Color.White)
            .margin({ left: 300 })
            .opacity(0)
            .onClick(() => {
              this.pageStack.pushPathByName('MyDeviceOne', null);
            });
        }
        .margin({ top: 30 });

        Row() {
          Image($r('app.media.img_16')).height(21);
        }
        .margin({ left: -220 });

        Scroll() {
          Column() {
            Row() {
              Image($r('app.media.img_6')).width(166).height(144).margin({ top: 33 });
              Image($r('app.media.img_9'))
                .width(36)
                .margin({ left: 31 });
            }
            .margin({ left: 50 });

            Image($r('app.media.img_10')).width(304).margin({ top: 20.5 });
            Image($r('app.media.img_17')).width(328).margin({ top: 20.5 });
            Image($r('app.media.img_13')).width(328).margin({ top: 12 });
            Image($r('app.media.img_14')).width(328).margin({ top: 6.5 });
          };
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off);
      }.backgroundColor('#f1f3f5');
    };
  }
}