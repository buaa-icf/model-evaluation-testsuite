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
import { SectionTitle } from '../components/SectionTitle';
import { ApplicationInfo, applicationInfoList } from '../viewModel/ApplicationInfo';
import { ClockTimeInfo } from '../viewModel/ClockInfo';
import { NavInfo } from '../common/NavInfo';
import ReminderService from '../common/ReminderService';

@Component
export struct BusinessPage {
  @State useApplicationList: ApplicationInfo[] = [];
  @State applicationList: ApplicationInfo[] = applicationInfoList;
  @State clockArr: ClockTimeInfo[] = [];
  @Consume('pageInfos') pageInfos: NavPathStack;
  private reminderService: ReminderService = new ReminderService();

  ClockIn() {
    setTimeout(() => {
      this.getCurrentTime();
      this.getUIContext().getPromptAction().showToast({
        message: '打卡成功',
        duration: 500
      });
    }, 500);
  }

  getCurrentTime() {
    let currentDateTime = new Date();
    // 使用 Date 对象的方法获取当前时间的小时、分钟、秒等信息
    let currentHour = currentDateTime.getHours();
    let currentMinute = currentDateTime.getMinutes();
    let currentSecond = currentDateTime.getSeconds();
    // 将获取到的时间信息进行组合
    let currentTime = ``;
    if (currentHour <= 9) {
      currentTime = `0${currentHour}`;
    } else {
      currentTime = `${currentHour}`;
    }
    if (currentMinute <= 9) {
      currentTime = `${currentTime}:0${currentMinute}`;
    } else {
      currentTime = `${currentTime}:${currentMinute}`;
    }
    if (currentSecond <= 9) {
      currentTime = `${currentTime}:0${currentSecond}`;
    } else {
      currentTime = `${currentTime}:${currentSecond}`;
    }
    let obj: ClockTimeInfo = new ClockTimeInfo(currentTime, currentHour, currentMinute, currentSecond);
    if (this.clockArr.length <= 1) {
      this.clockArr.push(obj);
    } else {
      this.clockArr[1] = obj;
    }
  }

  aboutToAppear(): void {
    let date: Date = new Date();
    let hours: number = date.getHours();
    let minutes: number = date.getMinutes();
    this.useApplicationList = applicationInfoList.slice(0, 2);
    this.reminderService.addReminder({ id: 10, hour: hours + Math.floor(minutes / 58), minute: (minutes + 2) % 60 });
  }

  @Builder
  ApplicationSection(list: ApplicationInfo[], isMore: boolean) {
    Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center }) {
      ForEach(list, (item: ApplicationInfo) => {
        Column() {
          Image(item.img)
            .fillColor(Color.White)
            .backgroundColor(item.bgColor)
            .borderRadius(5)
            .padding(5)
            .width(36)
            .height(36)
            .margin({
              bottom: 6
            });
          Text(item.title)
            .maxLines(1)
            .fontSize(12)
            .textOverflow({ overflow: TextOverflow.Ellipsis });

        }
        .width('20%')
        .margin({
          top: 5,
          bottom: 15
        })
        .onClick(() => {
          //TODO  添加成员跳转
        });
      }, (item: ApplicationInfo) => JSON.stringify(item));

      if (isMore) {
        Column() {
          Image($r('app.media.more_'))
            .borderRadius(5)
            .padding(5)
            .width(36)
            .height(36)
            .borderWidth(1)
            .borderColor('#aaaaaa')
            .margin({
              bottom: 6
            });
          Text('更多')
            .maxLines(1)
            .fontSize(12)
            .textOverflow({ overflow: TextOverflow.Ellipsis });

        }
        .width('20%')
        .margin({
          top: 5,
          bottom: 15
        })
        .onClick(() => {
        });
      }

    };
  }

  goToPage(type: number) {
    let url = '';
    if (type === 1) { //日历
      url = 'CalendarPage';
      this.pageInfos.pushPathByName(url, '');
      this.reminderService.addReminder({ id: 1, hour: 10, minute: 30 });
    } else if (type === 2) { //手机打卡
      url = 'ClockInPage';
      let params = new NavInfo('手机打卡', JSON.stringify(this.clockArr));
      this.pageInfos.pushPathByName(url, params);
    } else if (type === 3) { //待办审批
      url = 'ToDoPage';
      this.pageInfos.pushPathByName(url, '');
    }
  }

  build() {
    NavDestination() {
      Column() {


        Column() {
          Column() {
            SectionTitle({
              title: '日历',
              hasTip: true,
              tipWord: '暂无内容',
              onClickItem: (): void => this.goToPage(1),
            });
          }
          .backgroundColor(Color.White)
          .margin({
            bottom: 10
          })
          .borderRadius(10);

          Column() {
            SectionTitle({
              title: '手机打卡',
              onClickItem: (): void => this.goToPage(2)
            });
            Row() {
              if (this.clockArr.length === 0) {
                Text('轻松打卡，快乐工作')
                  .fontColor('#999999')
                  .fontSize(14)
                  .margin({
                    left: 10
                  });
              } else {
                Column() {
                  Text('首次');
                  Text(this.clockArr[0]?.currentDateTime)
                    .fontColor('#67c23a')
                    .fontWeight(FontWeight.Medium)
                    .fontSize(18)
                    .margin({
                      bottom: 10,
                      top: 5
                    });
                  if (this.clockArr.length === 2) {
                    Text('末次');
                    Text(this.clockArr[1]?.currentDateTime)
                      .fontColor('#67c23a')
                      .fontWeight(FontWeight.Medium)
                      .fontSize(18)
                      .margin({
                        top: 5
                      });
                  }

                }
                .alignItems(HorizontalAlign.Start);
              }

              Row() {
                Text('打卡')
                  .fontColor(Color.White)
                  .backgroundColor('#67c23a')
                  .width('100%')
                  .height('100%')
                  .borderRadius(100)
                  .textAlign(TextAlign.Center);
              }
              .padding(10)
              .width(90)
              .height(90)
              .borderWidth(1)
              .borderColor('#67c23a')
              .borderStyle(BorderStyle.Solid)
              .borderRadius(100)
              .onClick(() => {
                this.ClockIn();
              });
            }
            .width(BusinessConstants.FULL_WIDTH)
            .justifyContent(FlexAlign.SpaceBetween)
            .padding(10);
          }
          .backgroundColor(Color.White)
          .width(BusinessConstants.FULL_WIDTH)
          .margin({
            bottom: 10
          })
          .borderRadius(10);

          Column() {
            SectionTitle({
              title: '待办审批',
              hasTip: true,
              tipWord: '暂无移动待办',
              onClickItem: (): void => this.goToPage(3)
            });

          }
          .backgroundColor(Color.White)
          .margin({
            bottom: 10
          })
          .borderRadius(10);

        }
        .padding(10);

      }
      .width(BusinessConstants.FULL_WIDTH)
      .height(BusinessConstants.FULL_HEIGHT);

    }
    .hideTitleBar(true)
    .width(BusinessConstants.FULL_WIDTH)
    .height(BusinessConstants.FULL_HEIGHT)
    .backgroundColor('#f7f7f7');
  }
}
