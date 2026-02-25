/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

@Component
export struct TravelRecord {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  @Builder
  Title() {
    Column() {
      Flex({ direction: FlexDirection.Row }) {
        Image($r('app.media.ic_back'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
          .onClick(() => {
            this.pageStack.pop();
          })

        Flex({ justifyContent: FlexAlign.Center }) {
          Text('我的行程')
            .fontSize(25)
        }
        .height('50')

        Image($r('app.media.icon_more_dark_theme'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
      }
      .height('24vp')
      .width('100%')
      .margin({ bottom: '18vp' })
    }
    .width('100%')
    .padding({ top: '12vp', bottom: '16vp', left: '8' })
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        Tabs({ barPosition: BarPosition.Start }) {
          TabContent() {
            List({ space: 20 }) {
              ListItem() {
                Column() {
                  Flex({ direction: FlexDirection.Row }) {
                    Flex({ justifyContent: FlexAlign.Start }) {
                      Column({ space: 5 }) {
                        Text('地铁')
                        Text('蒋王庙->珠江路')
                      }
                      .alignItems(HorizontalAlign.Start)
                    }

                    Flex({ justifyContent: FlexAlign.End }) {
                      Column({ space: 5 }) {
                        Text('￥2.80元')
                        Text('2024-06-08 12:59:59')
                      }
                      .alignItems(HorizontalAlign.End)
                    }
                  }
                }
              }

              ListItem() {
                Column() {
                  Flex({ direction: FlexDirection.Row }) {
                    Flex({ justifyContent: FlexAlign.Start }) {
                      Column({ space: 5 }) {
                        Text('地铁')
                        Text('蒋王庙->珠江路')
                      }
                      .alignItems(HorizontalAlign.Start)
                    }

                    Flex({ justifyContent: FlexAlign.End }) {
                      Column({ space: 5 }) {
                        Text('￥2.80元')
                        Text('2024-06-08 12:59:59')
                      }
                      .alignItems(HorizontalAlign.End)
                    }
                  }
                }
              }

              ListItem() {
                Column() {
                  Flex({ direction: FlexDirection.Row }) {
                    Flex({ justifyContent: FlexAlign.Start }) {
                      Column({ space: 5 }) {
                        Text('地铁')
                        Text('蒋王庙->珠江路')
                      }
                      .alignItems(HorizontalAlign.Start)
                    }

                    Flex({ justifyContent: FlexAlign.End }) {
                      Column({ space: 5 }) {
                        Text('￥2.80元')
                        Text('2024-06-08 12:59:59')
                      }
                      .alignItems(HorizontalAlign.End)
                    }
                  }
                }
              }

              ListItem() {
                Column() {
                  Flex({ direction: FlexDirection.Row }) {
                    Flex({ justifyContent: FlexAlign.Start }) {
                      Column({ space: 5 }) {
                        Text('地铁')
                        Text('蒋王庙->珠江路')
                      }
                      .alignItems(HorizontalAlign.Start)
                    }

                    Flex({ justifyContent: FlexAlign.End }) {
                      Column({ space: 5 }) {
                        Text('￥2.80元')
                        Text('2024-06-08 12:59:59')
                      }
                      .alignItems(HorizontalAlign.End)
                    }
                  }
                }
              }

              ListItem() {
                Column() {
                  Flex({ direction: FlexDirection.Row }) {
                    Flex({ justifyContent: FlexAlign.Start }) {
                      Column({ space: 5 }) {
                        Text('地铁')
                        Text('蒋王庙->珠江路')
                      }
                      .alignItems(HorizontalAlign.Start)
                    }

                    Flex({ justifyContent: FlexAlign.End }) {
                      Column({ space: 5 }) {
                        Text('￥2.80元')
                        Text('2024-06-08 12:59:59')
                      }
                      .alignItems(HorizontalAlign.End)
                    }
                  }
                }
              }

              ListItem() {
                Column() {
                  Flex({ direction: FlexDirection.Row }) {
                    Flex({ justifyContent: FlexAlign.Start }) {
                      Column({ space: 5 }) {
                        Text('地铁')
                        Text('蒋王庙->珠江路')
                      }
                      .alignItems(HorizontalAlign.Start)
                    }

                    Flex({ justifyContent: FlexAlign.End }) {
                      Column({ space: 5 }) {
                        Text('￥2.80元')
                        Text('2024-06-08 12:59:59')
                      }
                      .alignItems(HorizontalAlign.End)
                    }
                  }
                }
              }

            }
            .height('100%')
            .width('95%')

          }
          .tabBar('已完成')
        }
      }
      .height('100%')
      .width('100%')
      .padding({ top: this.topRectHeight })
    }
    .hideTitleBar(true)
  }
}