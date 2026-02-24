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

import BusinessConstants from '../common/BusinessConstants';
import { NavInfo } from '../common/NavInfo';
import { ClockTimeInfo } from '../viewModel/ClockInfo';

interface SignData {
  id: number;
  signInText: string;
  isSignIn: Boolean;
  supplementSignInText: string;
  isSupplementSignIn: Boolean;
  signType: string;
  time: string;
  day: string;
}

interface List2Json {
  id: number;
  day: string;
  signTime: string;
  children: SignData[];
}

@Component
export struct SignInPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  // @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack()
  @State List1Data: List2Json[] = [
    {
      id: 1,
      day: '上午',
      signTime: '考勤时间',
      children: [
        {
          id: 1,
          signInText: '未签',
          isSignIn: false,
          supplementSignInText: '补签',
          isSupplementSignIn: false,
          signType: '',
          time: '09:00',
          day: '上',
        },
        {
          id: 2,
          signInText: '未签',
          isSignIn: false,
          supplementSignInText: '补签',
          isSupplementSignIn: false,
          signType: '',
          time: '12:00',
          day: '下',
        }
      ]
    },
    {
      id: 2,
      day: '下午',
      signTime: '',
      children: [
        {
          id: 1,
          signInText: '未签',
          isSignIn: false,
          supplementSignInText: '补签',
          isSupplementSignIn: false,
          signType: '',
          time: '13:15',
          day: '上',
        },
        {
          id: 2,
          signInText: '未签',
          isSignIn: false,
          supplementSignInText: '签退',
          isSupplementSignIn: true,
          signType: '手动签到',
          time: '14:00',
          day: '下',
        }
      ]
    },
  ];
  @State imageWH: number = 24;
  @State params: NavInfo = new NavInfo('打卡', '');
  @State clockArr: ClockTimeInfo[] = [];
  @State currentTime: string = ''; //时间
  @State currentDay: string = ''; //日期
  @State currentWeek: string = ''; //星期

  aboutToAppear(): void {
    this.getCurrentTime();
  }

  getCurrentTime() {
    let currentDateTime = new Date();
    // 使用 Date 对象的方法获取当前时间的小时、分钟、秒等信息
    let currentYear = currentDateTime.getFullYear();
    let currentMonth = currentDateTime.getMonth();
    let currentDate = currentDateTime.getDate();
    let currentWeek = currentDateTime.getDay();
    let currentHour = currentDateTime.getHours();
    let currentMinute = currentDateTime.getMinutes();
    let currentSecond = currentDateTime.getSeconds();
    // 将获取到的时间信息进行组合
    this.currentTime = `${this.getFullString(currentHour)}:${this.getFullString(currentMinute)}`;

    this.currentDay = `${this.getFullString(currentMonth + 1)} 月${this.getFullString(currentDate)}日`;

    this.currentWeek = this.getWeekdayFromNumber(currentWeek);

  }

  getWeekdayFromNumber(num: number) {
    switch (num) {
      case 1:
        return '星期一';
      case 2:
        return '星期二';
      case 3:
        return '星期三';
      case 4:
        return '星期四';
      case 5:
        return '星期五';
      case 6:
        return '星期六';
      case 7:
        return '星期天';
      default:
        return '无效的数字';
    }
  }

  getFullString(num: number): string {
    let value: string = '';
    if (num <= 9) {
      value = `0${num}`;
    } else {
      value = `${num}`;
    }
    return value;
  }

  getNewList1Data() {
    if (this.clockArr.length > 0) {
      this.clockArr.forEach((item, index) => {
        if (item.currentHour <= 12) {
          //上午
          if (index === 0) {
            this.List1Data[0].children[0].isSignIn = true;
            this.List1Data[0].children[0].time = item.currentDateTime;
            this.List1Data[0].children[0].signInText = '已签到';
          } else {
            this.List1Data[0].children[1].isSignIn = true;
            this.List1Data[0].children[1].time = item.currentDateTime;
            this.List1Data[0].children[1].signInText = '已签到';
          }
        } else {
          //下午
          if (index === 0) {
            this.List1Data[1].children[0].isSignIn = true;
            this.List1Data[1].children[0].time = item.currentDateTime;
            this.List1Data[1].children[0].signInText = '已签到';
          } else {
            this.List1Data[1].children[1].isSignIn = true;
            this.List1Data[1].children[1].time = item.currentDateTime;
            this.List1Data[1].children[1].signInText = '已签到';
          }
        }
      });
    }
  }

  @Builder
  NavDestinationHeaderBuilder() {
    Stack({ alignContent: Alignment.Top }) {
      //状态栏颜色
      Row() {
      }
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
      .width('100%')
      .height((AppStorage.get('statusHeight')))
      .backgroundColor(Color.Black);

      Row() {
        Row() {
          Image($r('app.media.arrow'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White)
            .rotate({
              x: 0,
              y: 0,
              z: 1,
              centerX: '50%',
              centerY: '50%',
              angle: 180
            })
            .onClick(() => {
              this.pageInfos.pop();
            });
          Image($r('app.media.kefu'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White);
        };

        Text(`打卡`)
          .fontColor(Color.White);
        Row() {
          Image($r('app.media.edit'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White);
          Image($r('app.media.more_2'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White);
        };

      }
      .backgroundColor(Color.Black)
      .padding({
        left: 10,
        right: 10
      })
      .justifyContent(FlexAlign.SpaceBetween)
      .height(44)
      .width(BusinessConstants.FULL_WIDTH);
    };
  }

  build() {
    NavDestination() {
      Column() {
        this.NavDestinationHeaderBuilder();
        Row() {
          Text('华为云楼')
            .fontColor('#666666');
          Text('选择打卡地点')
            .fontColor('#2FAAFF');
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width('96%')
        .height(46);

        Column() {
          Row({ space: 16 }) {
            Text(this.currentTime)
              .fontWeight(500)
              .fontSize(36);
            Text(this.currentDay);
            Text(this.currentWeek);
          }
          .width('96%')
          .height(80);
        }
        .width('100%')
        .height(80)
        .backgroundColor('#EDEFF3');

        List({ space: 20 }) {
          ForEach(this.List1Data, (item: List2Json) => {
            ListItem() {
              Column() {
                Row() {
                  Text(item.day)
                    .fontColor('#999999')
                    .textAlign(TextAlign.End)
                    .width('50%');
                  Text(item.signTime)
                    .fontColor('#999999')
                    .width('20%');
                }
                .width('96%')
                .justifyContent(FlexAlign.SpaceBetween);

                ForEach(item.children, (subItem: SignData) => {
                  Row() {
                    Row() {
                      Text(subItem.day)
                        .width(16)
                        .height(16)
                        .fontColor('#2FAAFF')
                        .fontSize(10)
                        .textAlign(TextAlign.Center)
                        .border({ width: 1, color: '#2FAAFF' })
                        .borderRadius(8);
                    }
                    .width('10%')
                    .justifyContent(FlexAlign.Center)
                    .margin({ top: 20 });

                    Row() {
                      Text(subItem.signInText)
                        .fontColor('#FB6B6C');
                      Row({ space: 5 }) {
                        if (!subItem.isSignIn) { //false显示补签
                          Text(subItem.signType)
                            .fontColor('#2FAAFF');
                          Text(subItem.supplementSignInText)
                            .fontColor('#FFFFFF')
                            .backgroundColor(subItem.isSupplementSignIn ? '#2FAAFF' : '#FB6B6C')
                            .padding({
                              top: 5,
                              bottom: 5,
                              left: 10,
                              right: 10
                            })
                            .borderRadius(15);
                        }


                      };
                    }
                    .width('70%')
                    .padding({
                      top: 20,
                      bottom: 20,
                      left: 6,
                      right: 6
                    })
                    .border({ width: 1, color: '#2FAAFF' })
                    .backgroundColor('#F2FAFF')
                    .margin({ top: 20 })
                    .justifyContent(FlexAlign.SpaceBetween);

                    Row() {
                      Text(subItem.time)
                        .fontColor('#999999')
                        .fontSize(14);
                    }
                    .justifyContent(FlexAlign.Center)
                    .margin({ top: 20 })
                    .width('20%');
                  }
                  .width('96%');
                });
              }.width('100%');
            };
          });
        }
        .margin({ top: 20 });

        Row() {
          Row({ space: 5 }) {
            Image($r('app.media.weizhi'))
              .width(20)
              .height(20)
              .fillColor('#FB6B6C');
            Divider()
              .vertical(true)
              .color('#2FAAFF')
              .strokeWidth(1)
              .height(50);
            Text('江苏省南京市雨花台区华为路')
              .fontSize(14)
              .fontColor('#2FAAFF');
          };

          Row() {
            Text('刷新')
              .fontSize(14)
              .fontColor('#2FAAFF')
              .height(80)
              .padding({ left: 5, right: 5 })
              .backgroundColor('#E6F4FF');
            Text('绑定Wifi')
              .fontSize(14)
              .fontColor('#2FAAFF')
              .height(80)
              .padding({ left: 5, right: 5 })
              .backgroundColor('#D8EFFE');
          }
          .height(80);
        }
        .backgroundColor('#F2FAFF')
        .width('96%')
        .height(80)
        .margin({ top: 30 })
        .justifyContent(FlexAlign.SpaceBetween);
      }
      .width('100%')
      .height('100%');
    }
    .width(BusinessConstants.FULL_WIDTH)
    .height(BusinessConstants.FULL_HEIGHT)
    .backgroundColor('#f7f7f7')
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      // 在NavDestination中能够拿到传来的NavPathInfo和当前所处的NavPathStack
      try {
        this.params = (ctx?.pathInfo?.param as NavInfo);
        this.clockArr = JSON.parse(this.params.params);
        this.getNewList1Data();
      } catch (e) {
      }
    });

  }
}
