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
export struct DiscoveryPage {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @State tabArray: Array<string> = ['关注', '推荐', '活动', '涨知识'];
  @State focusIndex: number = 0;
  scrollerForList: Scroller = new Scroller();
  private controller: TabsController = new TabsController();

  @Builder
  Tab(tabName: string, tabIndex: number) {
    Column() {
      Text(tabName)
        .fontSize(tabIndex === this.focusIndex ? 22 : 16);
      if (tabIndex === this.focusIndex) {
        Image($r('app.media.a_lot_personal_run'))
          .width('10vp')
          .height('2vp');
      }
    }
    .width(70)
    .borderRadius({ topLeft: 10, topRight: 10 })
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.controller.changeIndex(tabIndex);
      this.focusIndex = tabIndex;
    });
  }

  build() {
    Column() {
      Row() {
        List({ scroller: this.scrollerForList }) {
          ForEach(this.tabArray, (item: string, index: number) => {
            ListItem() {
              this.Tab(item, index);
            };
          });
        }
        .listDirection(Axis.Horizontal)
        .scrollBar(BarState.Off);
      }
      .height(50)
      .justifyContent(FlexAlign.Start)
      .width('100%');

      Tabs({ barPosition: BarPosition.Start, controller: this.controller }) {
        TabContent() {
          Scroll() {
            Column({ space: 10 }) {
              Row() {
                Image($r('app.media.a_lot_personal_run'))
                  .width('100%')
                  .height('10%');
              };

              List({ space: 10 }) {
                ListItem() {
                  Column({ space: 5 }) {
                    Row() {
                      Row({ space: 5 }) {
                        Image($r('app.media.touxiang1'))
                          .width('40vp')
                          .height('40vp')
                          .borderRadius('24vp');
                        Text('吃肉不上头');
                      };

                      Button('关注')
                        .backgroundColor('#FF50E5E5')
                        .fontColor(Color.White)
                        .width('60vp')
                        .height('30vp');
                    }
                    .justifyContent(FlexAlign.SpaceBetween)
                    .width('95%');

                    Row() {
                      Image($r('app.media.a_lot_personal_run'))
                        .width('100vp')
                        .height('100vp')
                        .borderRadius(10);
                      Image($r('app.media.bilik'))
                        .width('100vp')
                        .height('100vp')
                        .borderRadius(10);
                      Image($r('app.media.figer'))
                        .width('100vp')
                        .height('100vp')
                        .borderRadius(10);
                    }
                    .width('95%')
                    .justifyContent(FlexAlign.SpaceBetween);
                  }
                  .width('100%');
                };
              }
              .height('80%')
              .scrollBar(BarState.Off);

            }
            .width('100%')
            .height('100%');
          }
          .scrollBar(BarState.Off)
          .width('100%')
          .height('100%');

        };

        TabContent() {
          Scroll() {
            Column() {
              Row() {
                Image($r('app.media.men15'))
                  .height('10%')
                  .width('100%');
              }
              .width('100%');
            }
            .width('100%')
            .height('100%');
          };
        };

        TabContent() {
          Text('我是页面 ' + '活动' + ' 的内容')
            .height(300)
            .width('100%')
            .fontSize(30);
        };

        TabContent() {
          Text('我是页面 ' + '涨知识' + ' 的内容')
            .height(300)
            .width('100%')
            .fontSize(30);
        };
      }
      .barMode(BarMode.Scrollable)
      .barHeight(0)
      .animationDuration(100)
      .onChange((index: number) => {
        this.focusIndex = index;
        this.scrollerForList.scrollToIndex(index, true, ScrollAlign.CENTER);
      });
    }
    .alignItems(HorizontalAlign.Start)
    .width('100%')
    .height('100%')
    .margin({ top: this.topRectHeight });
  }
}