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
export struct HealthReport {
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column() {
        List({ space: 5 }) {
          ListItem() {
            Row() {
              Row({ space: 10 }) {
                Image($r('app.media.app_icon'))
                  .width('40vp');
                Column({ space: 5 }) {
                  Row() {
                    Text('健康周报');
                    Text('2021-06-08')
                      .fontSize('12fp');
                  }
                  .justifyContent(FlexAlign.SpaceBetween)
                  .width('80%');
                }
                .alignItems(HorizontalAlign.Start);
              }
              .margin({ left: '20vp' });
            }
            .width('100%');
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height('70vp');

          ListItem() {
            Row() {
              Row({ space: 10 }) {
                Image($r('app.media.app_icon'))
                  .width('40vp');
                Column({ space: 5 }) {
                  Row() {
                    Text('健康周报');
                    Text('2021-06-08')
                      .fontSize('12fp');
                  }
                  .justifyContent(FlexAlign.SpaceBetween)
                  .width('80%');
                }
                .alignItems(HorizontalAlign.Start);
              }
              .margin({ left: '20vp' });
            }
            .width('100%');
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height('70vp');

          ListItem() {
            Row() {
              Row({ space: 10 }) {
                Image($r('app.media.app_icon'))
                  .width('40vp');
                Column({ space: 5 }) {
                  Row() {
                    Text('健康周报');
                    Text('2021-06-08')
                      .fontSize('12fp');
                  }
                  .justifyContent(FlexAlign.SpaceBetween)
                  .width('80%');
                }
                .alignItems(HorizontalAlign.Start);
              }
              .margin({ left: '20vp' });
            }
            .width('100%');
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height('70vp');
        }
        .width('100%')
        .height('98%')
        .margin({ top: '10vp' });
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#f3f2f7');
    }
    .size({ width: '100%', height: '100%' })
    .title('健康报告')
    .padding({ top: this.topRectHeight });
  }
}