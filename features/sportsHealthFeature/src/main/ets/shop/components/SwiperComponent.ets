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
export struct SwiperComponent {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @StorageLink('bottomRectHeight') bottomRectHeight: number = 0;
  private swiperController: SwiperController = new SwiperController();

  build() {
    Column({ space: 5 }) {
      Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
        Text('减脂商城')
          .fontSize('30fp')
          .fontWeight(FontWeight.Bold)
          .margin({ left: 15 });
        Row() {
          Image($r('app.media.input_search'))
            .width('20vp');
          Image($r('app.media.startIcon'))
            .width('20vp');
        }.margin({ right: 15 });
      }
      .margin({ bottom: '10vp' })
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP]);

      Swiper(this.swiperController) {
        Stack() {
          Image($r('app.media.bread'));
          Text('持久饱腹满足感')
            .fontWeight(5)
            .fontSize(30)
            .fontColor(Color.White);
        };

        Text('0')
          .width('90%')
          .height('100%')
          .backgroundColor(Color.Gray)
          .textAlign(TextAlign.Center)
          .fontSize(30);

        Text('1')
          .width('90%')
          .height('100%')
          .backgroundColor(Color.Green)
          .textAlign(TextAlign.Center)
          .fontSize(30);

        Text('2')
          .width('90%')
          .height('100%')
          .backgroundColor(Color.Pink)
          .textAlign(TextAlign.Center)
          .fontSize(30);
      }
      .loop(true)
      .width('95%')
      .height('20%')
      .borderRadius(10);

      List({ space: 5 }) {
        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('烫')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('方便代餐')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('滚')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('控卡主食')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('减')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('助燃嗨吃')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('脂')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('体脂秤')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('季')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('运动装备')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('领')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('低卡零食')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('劵')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('高蛋白')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('更')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('咖啡冲调')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('优')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('营养早餐')
              .fontSize(14);
          };
        };

        ListItem() {
          Column({ space: 5 }) {
            Stack() {
              Image($r('app.media.tang1'))
                .width('50vp')
                .borderRadius(10)
                .width(50)
                .height(50);
              Text('惠')
                .fontSize(40)
                .fontColor(Color.White);
            };

            Text('更多')
              .fontSize(14);
          };
        };
      }
      .width('90%')
      .lanes(5);


      WaterFlow() {
        FlowItem() {
          Stack({ alignContent: Alignment.TopStart }) {
            Image($r('app.media.recommendation1'))
              .height('200vp')
              .borderRadius(10);
            Column({ space: 10 }) {
              Text('[ 热辣 ] 推荐');
              Column() {
                Column().height('5vp');
                Text('21天控卡减脂餐')
                  .fontSize('13vp')
                  .fontColor(Color.White)
                  .margin({
                    top: '1px',
                    left: '12px',
                    bottom: '1px',
                    right: '9px'
                  });
              }.borderRadius(20)
              .height(25)
              .backgroundColor('#206DF5')
              .width('30%');
            }
            .margin({ left: 10, top: 10 })
            .alignItems(HorizontalAlign.Start);

          };

        };

        FlowItem() {
          Stack({ alignContent: Alignment.Start }) {
            Image($r('app.media.recommendation2'))
              .height('100vp')
              .borderRadius(10);
            Column({ space: 10 }) {
              Text('控卡代餐');
              Column() {
                Column().height('3vp');
                Text('2件9折')
                  .fontSize('13vp')
                  .fontColor(Color.White)
                  .margin({
                    top: '1px',
                    left: '12px',
                    bottom: '1px',
                    right: '9px'
                  });
              }.borderRadius(20)
              .height(23)
              .backgroundColor('#206DF5')
              .width('20%');
            }
            .padding({ left: 5, top: 5 })
            .alignItems(HorizontalAlign.Start);

          };
        };

        FlowItem() {
          Stack({ alignContent: Alignment.Start }) {
            Image($r('app.media.recommendation3'))
              .height('100vp')
              .borderRadius(10);
            Column({ space: 10 }) {
              Text('低脂零食');
              Column() {
                Column().height('3vp');
                Text('3件85折')
                  .fontSize('13vp')
                  .fontColor(Color.White)
                  .margin({
                    top: '1px',
                    left: '12px',
                    bottom: '1px',
                    right: '9px'
                  });
              }.borderRadius(20)
              .height(23)
              .backgroundColor('#206DF5')
              .width('20%');

            }
            .padding({ left: 5, top: 5 })
            .alignItems(HorizontalAlign.Start);

          };
        };

        FlowItem() {
          Stack({ alignContent: Alignment.Start }) {
            Image($r('app.media.recommendation4'))
              .height('100vp')
              .borderRadius(10);
            Column({ space: 10 }) {
              Text('体脂测量');
              Column() {
                Column().height('3vp');
                Text('领劵立减5元')
                  .fontSize('13vp')
                  .fontColor(Color.White)
                  .margin({
                    top: '1px',
                    left: '12px',
                    bottom: '1px',
                    right: '9px'
                  });
              }.borderRadius(20)
              .height(23)
              .backgroundColor('#206DF5')
              .width('25%');

            }
            .padding({ left: 5, top: 5 })
            .alignItems(HorizontalAlign.Start);

          };
        };

        FlowItem() {
          Stack({ alignContent: Alignment.Start }) {
            Image($r('app.media.recommendation5'))
              .height('100vp')
              .borderRadius(10);
            Column({ space: 10 }) {
              Text('快乐燃脂');
              Column() {
                Column().height('3vp');
                Text('领劵立减10元')
                  .fontSize('13vp')
                  .fontColor(Color.White)
                  .margin({
                    top: '1px',
                    left: '12px',
                    bottom: '1px',
                    right: '9px'
                  });
              }.borderRadius(20)
              .height(23)
              .backgroundColor('#206DF5')
              .width('25%');
            }
            .padding({ left: 5, top: 5 })
            .alignItems(HorizontalAlign.Start);

          };
        };

        FlowItem() {
          Stack({ alignContent: Alignment.Start }) {
            Image($r('app.media.recommendation2'))
              .height('100vp')
              .borderRadius(10);
            Column() {
              Text('[热辣]推荐');
              Text('21天控卡减脂餐');
            }
            .padding({ left: 5, top: 5 })
            .alignItems(HorizontalAlign.Start);

          };
        };

        FlowItem() {
          Stack({ alignContent: Alignment.Start }) {
            Image($r('app.media.recommendation2'))
              .height('100vp')
              .borderRadius(10);
            Column() {
              Text('[热辣]推荐');
              Text('21天控卡减脂餐');
            }
            .padding({ left: 5, top: 5 })
            .alignItems(HorizontalAlign.Start);

          };
        };
      }
      .width('95%')
      .columnsTemplate('1fr 1fr')
      .columnsGap(10)
      .rowsGap(5)
      .layoutWeight(1);
    }
    .width('100%')
    .padding({
      bottom: this.bottomRectHeight
    })
    .margin({
      top: this.topRectHeight
    });
  }
}