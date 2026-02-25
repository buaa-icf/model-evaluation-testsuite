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
export struct MessagePage {
  @State currentIndex: number = 0;
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  @Builder
  tabBuilder(title: string, targetIndex: number) {
    Column() {
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#1698CE' : '#6B6B6B');
    };
  }

  build() {
    NavDestination() {
      Column() {
        Tabs({ barPosition: BarPosition.Start }) {
          TabContent() {
            List({ space: 5 }) {
              ListItem() {
                Row() {
                  Row({ space: 10 }) {
                    Image($r('app.media.app_icon'))
                      .width('40vp');
                    Column({ space: 5 }) {
                      Row() {
                        Text('健康运动通知');
                        Text('2021-06-08')
                          .fontSize('12fp');
                      }
                      .justifyContent(FlexAlign.SpaceBetween)
                      .width('80%');

                      Text('欢迎来到健康运动')
                        .fontSize('12fp');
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
                        Text('监控通知');
                        Text('2021-06-08')
                          .fontSize('12fp');
                      }
                      .justifyContent(FlexAlign.SpaceBetween)
                      .width('80%');

                      Text('欢迎来到健康运动')
                        .fontSize('12fp');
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
                        Text('健康通知');
                        Text('2021-06-08')
                          .fontSize('12fp');
                      }
                      .justifyContent(FlexAlign.SpaceBetween)
                      .width('80%');

                      Text('欢迎来到健康运动')
                        .fontSize('12fp');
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
            .height('98%');

          }.tabBar(this.tabBuilder('个人消息', 0))
          .backgroundColor('#F1F3F5');

          TabContent() {
            List() {
              ListItem() {
                Row() {
                  Row({ space: 10 }) {
                    Image($r('app.media.app_icon'))
                      .width('40vp');
                    Column({ space: 5 }) {
                      Row() {
                        Text('健康通知');
                        Text('2021-06-08')
                          .fontSize('12fp');
                      }
                      .justifyContent(FlexAlign.SpaceBetween)
                      .width('80%');

                      Text('欢迎来到健康运动')
                        .fontSize('12fp');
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
            .height('100%')
            .margin({ top: '10vp' });

          }.tabBar(this.tabBuilder('客服消息', 1))
          .backgroundColor('#F1F3F5');

        }
        .animationDuration(0)
        .backgroundColor(Color.White)
        .onChange((index: number) => {
          this.currentIndex = index;
        });

      }
      .width('100%')
      .height('100%')
      .backgroundColor('#f3f2f7');

    }
    .size({ width: '100%', height: '100%' })
    .padding({ top: this.topRectHeight })
    .title('消息中心');
  }
}