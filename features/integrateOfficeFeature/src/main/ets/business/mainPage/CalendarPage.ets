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

import { hilog } from '@kit.PerformanceAnalysisKit';
import BusinessConstants from '../common/BusinessConstants';
import { CJDateItem, VariableCalendar } from '../components/Calendar';
import { CalendarInfo, calendarInfoList } from '../viewModel/CalendarInfo';
import { EmptyComponent } from '../components/EmptyComponent';
import { Reminder } from '../common/Reminder';

@Component
export struct CalendarPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  private TAG = 'HuaweiCalendarDemo';
  @State currentDate: string = '';
  @State selectItem: CJDateItem = new CJDateItem(new Date());
  @State imageWH: number = 24;
  @State title: string = '';
  @State list: CalendarInfo[] = [];
  @State reminderId: number = 1;

  aboutToAppear(): void {
    this.title = `${this.selectItem.fullYear}年${this.selectItem.month + 1}月`;
    this.getDate();
  }

  getCurrentDate() {
    let str = `${this.selectItem.fullYear}`;
    if (this.selectItem.month + 1 >= 10) {
      str = `${str}-${this.selectItem.month + 1}`;
    } else {
      str = `${str}-0${this.selectItem.month + 1}`;
    }

    if (this.selectItem.date >= 10) {
      str = `${str}-${this.selectItem.date}`;
    } else {
      str = `${str}-0${this.selectItem.date}`;
    }
    return str;
  }

  getDate() {
    this.currentDate = this.getCurrentDate();
    this.list = calendarInfoList.filter(v => v.date === this.currentDate);
  }

  getSelectItem(item: CJDateItem) {
    this.selectItem = item;
    this.getDate();
  }

  getTitle(title: string) {
    this.title = title;
  }

  @Builder
  NavigationMenus() {
    Row() {
      Stack() {
        Image($r('app.media.plus_back'))
          .width('140px')
          .height('140px');
        Reminder();
      };

      Stack() {
        Image($r('app.media.ic_public_more'))
          .width('84px')
          .height('84px');
        Image($r('app.media.plus_back'))
          .width('140px')
          .height('140px');
      }
      .margin({ left: '28px' })
      .padding({
        right: '56px'
      })
      .onClick(() => {
        this.pageInfos.pushPath({ name: 'PersonalSet' });
      });
    }
    .margin({
      top: 8
    });
  }

  @Builder
  NavDestinationHeaderBuilder() {
    Stack({ alignContent: Alignment.Top }) {
      // 状态栏颜色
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
          Image($r('app.media.service'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White);
        };

        Text(this.title)
          .fontColor(Color.White);
        Row() {
          Image($r('app.media.edit_'))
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
      .zIndex(100)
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
        //导航
        // this.NavDestinationHeaderBuilder()
        VariableCalendar({
          getSelectItem: (item: CJDateItem): void => this.getSelectItem(item),
          getYearAndMonth: (title: string): void => this.getTitle(title)
        });

        if (this.list.length > 0) {
          List() {
            ForEach(this.list, (item: CalendarInfo) => {
              ListItem() {
                Column() {
                  Row() {
                    Image($r('app.media.time'))
                      .width(16)
                      .height(16)
                      .margin({
                        right: 8
                      });
                    Text(`${item.startTime}-${item.endTime}`);
                  };

                  Text(`${item.title}`)
                    .margin({
                      top: 8
                    });
                }
                .padding(10)
                .alignItems(HorizontalAlign.Start);
              };
            }, (item: CalendarInfo) => JSON.stringify(item)); // + Math.random()
          }
          .layoutWeight(1)
          .padding({
            bottom: 10
          })
          .backgroundColor(Color.White)
          .borderWidth({
            top: 4
          })
          .margin({
            top: 10
          })
          .borderColor('#f7f7f7')
          .borderStyle(BorderStyle.Solid)
          .divider({ strokeWidth: 1, color: '#eeeeee', }); // 每行之间的分界线
        } else {
          EmptyComponent({
            message: '暂无数据'
          })
            .layoutWeight(1);
        }

      };
    }
    .width(BusinessConstants.FULL_WIDTH)
    .height(BusinessConstants.FULL_HEIGHT)
    .backgroundColor('#f7f7f7')
    .menus(this.NavigationMenus)
    .title(this.title)
    .onReady((ctx: NavDestinationContext) => {
      // 在NavDestination中能够拿到传来的NavPathInfo和当前所处的NavPathStack
      try {
        let str: string = (ctx?.pathInfo?.param as string);
      } catch (e) {
        hilog.error(0x0001, this.TAG, 'showToast error: %{public}s ', JSON.stringify(e));
      }
    });
  }
}
