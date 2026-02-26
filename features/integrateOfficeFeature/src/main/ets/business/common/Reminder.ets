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

import { abilityAccessCtrl, common, PermissionRequestResult, Permissions } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { calendarManager } from '@kit.CalendarKit'; // 日程管理模块
import { preferences } from '@kit.ArkData'; // 用户首选项
import { JSON } from '@kit.ArkTS';
import { hilog } from '@kit.PerformanceAnalysisKit';


const TAG = 'Calendar_Switch';
const COLUMN_SPACE = 25;
const FONT_WEIGHT = 500;
const OPACITY = 0.5;
const STROKE_WIDTH = 1;


@Component
export struct Reminder {
  // 是否显示半模态转场标志位
  @State isSystemAddShow: boolean = false;
  // 日程标题
  @State title: string = '';
  // 日程地点
  @State location: string = '';
  // 日程开始时间
  @State startTime: Date = new Date();
  // 日程开始时间字符串
  @State scheduleStartTime: string = '';
  // 日程结束时间
  @State endTime: Date = new Date();
  // 日程结束时间字符串
  @State scheduleEndTime: string = '';
  // 日程说明
  @State describe: string = '';
  // 日程提醒时间index
  @State reminderTimeIndex: number = 0;
  // 日程提醒时间选项
  private reminderTimeArray: number[] = [0];
  // CalendarManager日程管理对象
  private calendarMgr: calendarManager.CalendarManager | null = null;
  // 创建时间、日期格式化对象。
  private dateFormat = new Intl.DateTimeFormat('zh-CN', { dateStyle: 'short', timeStyle: 'short' });
  // Preferences对象
  private dataPreferences: preferences.Preferences | null = null;
  // 上下文context
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
  // 日历Calendar对象
  private calendar: calendarManager.Calendar | undefined = undefined;
  // 日历配置信息
  private config: calendarManager.CalendarConfig = {
    // 打开日程提醒
    enableReminder: true,
    // 设置日历账户颜色。可选项
    color: Color.Green
  };
  // 日历账户信息
  private myCalendarAccount: calendarManager.CalendarAccount = {
    // 日历账户名称
    name: 'test',
    // 日历账户类型。LOCAL表示本地账户
    type: calendarManager.CalendarType.LOCAL,
    // 日历账户显示名称，该字段如果不填，创建的日历账户在界面显示为空字符串。
    displayName: 'test'
  };
  // 日程提醒时间选项
  private reminderTimeOption: string[] =
    ['准时', '1分钟前', '5分钟前', '30分钟前', '1小时前'];
  // 日程点数组，用于应用持久化存储日程信息
  private scheduleData: Array<ScheduleInfo> = [];
  // 日程点年月日数组，用于月视图和周视图日程点刷新
  private scheduleArray: string[] = [];

  aboutToAppear() {
    const permissions: Permissions[] = ['ohos.permission.READ_CALENDAR', 'ohos.permission.WRITE_CALENDAR'];
    // 获取AtManager实例
    let atManager = abilityAccessCtrl.createAtManager();
    // 向用户申请系统日历读写权限
    atManager.requestPermissionsFromUser(this.context, permissions).then((result: PermissionRequestResult) => {
      hilog.info(0X0000, TAG, `get Permission success, result: ${JSON.stringify(result)}`);
      // 根据上下文获取CalendarManager对象，用于管理日历。
      this.calendarMgr = calendarManager.getCalendarManager(this.context);
      // 获取Calendar对象
      this.calendarMgr.getCalendar(this.myCalendarAccount).then((data: calendarManager.Calendar) => {
        this.calendar = data;
        // 设置日历配置信息
        this.calendar.setConfig(this.config).then(() => {
          hilog.info(0X0000, TAG, `Succeeded in setting config, data->${JSON.stringify(this.config)}`);
        }).catch((err: BusinessError) => {
          hilog.error(0X0000, TAG, `Failed to set config. Code: ${err.code}, message: ${err.message}`);
        });
      }).catch(() => {
        // 如果日历账户不存在，则创建日历账户
        this.calendarMgr?.createCalendar(this.myCalendarAccount).then((data: calendarManager.Calendar) => {
          // 请确保日历账户创建成功后，再进行后续相关操作
          this.calendar = data;
          // 设置日历账户
          this.calendar?.setConfig(this.config).then(() => {
            hilog.info(0X0000, TAG, `Succeeded in setting config, data->${JSON.stringify(this.config)}`);
          }).catch((err: BusinessError) => {
            hilog.error(0X0000, TAG, `Failed to set config. Code: ${err.code}, message: ${err.message}`);
          });
        }).catch((error: BusinessError) => {
          hilog.error(0X0000, TAG, `Failed to create calendar. Code: ${error.code}, message: ${error.message}`);
        });
      });
    }).catch((error: BusinessError) => {
      hilog.error(0X0000, TAG, `get Permission error, error. Code: ${error.code}, message: ${error.message}`);
    });
  }

  addSchedule(startDate: Date, endDate: Date) {
    // 当前日期设置为开始日期
    let currentDateTime = new Date(startDate);
    let endDateTime = new Date(endDate);
    // 使用 while 循环遍历日期范围
    while (currentDateTime <= endDateTime) {
      // 只保留日期部分，格式化为 yyyy/MM/dd
      let scheduleTime =
        currentDateTime.toLocaleDateString('zh-CN', { year: 'numeric', month: '2-digit', day: '2-digit' })
          .replace(/\//g, '/');
      // 将生成的字符串中的月份和日期部分的零去掉（如果有的话）
      let parts = scheduleTime.split('/');
      // 去掉日期前的零（如果有的话）
      let formattedMonth = parts[1].replace(/^0/, '');
      let formattedDay = parts[2].replace(/^0/, '');
      scheduleTime = `${parts[0]}/${formattedMonth}/${formattedDay}`;
      // 将当前日期加一天
      currentDateTime.setDate(currentDateTime.getDate() + 1);
      if (!this.scheduleArray.includes(scheduleTime)) {
        this.scheduleArray.push(scheduleTime);
      }
    }
  }

  /**
   * 日程提醒时间菜单
   */
  @Builder
  reminderTimeMenu() {
    Column() {
      ForEach(this.reminderTimeOption, (item: string, index: number) => {
        Column() {
          Flex({
            direction: FlexDirection.Row,
            justifyContent: FlexAlign.SpaceBetween,
            alignItems: ItemAlign.Center
          }) {
            Text(item)
              .fontSize($r('app.integer.calendar_switch_size_fifteen'));
            Image($r('app.media.up'))
              .visibility(this.reminderTimeIndex === index ? Visibility.Visible : Visibility.Hidden)
              .width($r('app.integer.calendar_switch_size_twenty'))
              .height($r('app.integer.calendar_switch_size_twenty'));
          }
          .height($r('app.integer.calendar_switch_size_forty_eight'));

          Divider()
            .visibility(index !== this.reminderTimeOption.length - 1 ? Visibility.Visible : Visibility.Hidden)
            .width($r('app.string.calendar_switch_full_size'));
        }
        .width($r('app.integer.calendar_switch_size_ninety'))
        .onClick(() => {
          this.reminderTimeIndex = index;
          switch (item) {
            case '准时':
              this.reminderTimeArray = [0];
              break;
            case '1分钟前':
              this.reminderTimeArray = [1];
              break;
            case '5分钟前':
              this.reminderTimeArray = [5];
              break;
            case '30分钟前':
              this.reminderTimeArray = [30];
              break;
            case '1小时前':
              this.reminderTimeArray = [60];
              break;
          }
        });
      }, (item: string) => item);
    }
    .borderRadius($r('app.integer.calendar_switch_size_ten'))
    .width($r('app.integer.calendar_switch_size_hundred'))
    .backgroundColor(Color.White)
    .focusable(false);
  }

  /**
   * 提醒时间设置项
   */
  @Builder
  reminderTime() {
    Row() {
      Text($r('app.string.calendar_switch_reminder_time'))
        .fontSize($r('app.integer.calendar_switch_size_sixteen'))
        .fontColor(Color.Gray);
      Blank();
      Row() {
        Text(this.reminderTimeOption[this.reminderTimeIndex])
          .fontSize($r('app.integer.calendar_switch_size_fifteen'));
        Image($r('app.media.down'))
          .width($r('app.integer.calendar_switch_size_twenty_two'))
          .height($r('app.integer.calendar_switch_size_sixteen'))
          .margin({
            left: $r('app.integer.calendar_switch_size_eight'),
            right: $r('app.integer.calendar_switch_size_eight')
          });
      }
      .bindMenu(this.reminderTimeMenu(), { placement: Placement.Top });
    }
    .width($r('app.string.calendar_switch_full_size'))
    .height($r('app.integer.calendar_switch_size_forty_eight'))
    .borderRadius($r('app.integer.calendar_switch_size_ten'))
    .backgroundColor(Color.White)
    .padding({
      left: $r('app.integer.calendar_switch_size_sixteen'),
      right: $r('app.integer.calendar_switch_size_sixteen')
    });
  }

  /**
   * 新建日程页面
   */
  @Builder
  addScheduleInfo() {
    Column({ space: COLUMN_SPACE }) {
      Row() {
        Text($r('app.string.calendar_switch_cancel'))
          .fontSize($r('app.integer.calendar_switch_size_eighteen'))
          .fontColor(Color.Red)
          .onClick(() => {
            this.isSystemAddShow = false;
          });
        Text($r('app.string.calendar_switch_new_schedule'))
          .fontSize($r('app.integer.calendar_switch_size_twenty_two'))
          .fontWeight(FONT_WEIGHT);
        Text($r('app.string.calendar_switch_add'))
          .fontSize($r('app.integer.calendar_switch_size_eighteen'))
          .fontColor(this.title === '' ? Color.Gray : Color.Black)
          .onClick(() => {
            if (this.title === '') {
              this.getUIContext().showAlertDialog({
                message: $r('app.string.calendar_switch_title_msg'),
                alignment: DialogAlignment.Center
              });
              return;
            }
            if (this.startTime.getTime() >= this.endTime.getTime()) {
              // 结束时间需要大于开始时间
              this.getUIContext().showAlertDialog({
                message: $r('app.string.calendar_switch_time_msg'),
                alignment: DialogAlignment.Center
              });
              return;
            }

            const EVENT_NOT_REPEATED: calendarManager.Event = {
              // 日程标题
              title: this.title,
              // 地点
              location: { location: this.location },

              type: calendarManager.EventType.NORMAL,
              // 日程开始时间，需要13位时间戳。
              startTime: this.startTime.getTime(),
              // 日程结束时间，需要13位时间戳。
              endTime: this.endTime.getTime(),
              // 日程提醒时间，单位为分钟。填写x分钟，即距开始时间提前x分钟提醒，不填时，默认为不提醒。为负值时表示延期多长时间提醒。
              reminderTime: this.reminderTimeArray
            };
            // 创建日程
            this.calendar?.addEvent(EVENT_NOT_REPEATED).then((data: number) => {
              hilog.info(0X0000, TAG, `Succeeded in adding event, id -> ${data}`);
            }).catch((err: BusinessError) => {
              hilog.error(0X0000, TAG, `Failed to addEvent. Code: ${err.code}, message: ${err.message}`);
            });
            // 新增日程
            const PARTS: string[] = this.scheduleStartTime.split(' ');
            this.scheduleData.push(new ScheduleInfo(this.title, this.location, this.startTime,
              this.endTime, this.describe, PARTS[0], this.reminderTimeArray));
            this.addSchedule(this.startTime, this.endTime);
            // 获取Preferences实例
            let options: preferences.Options = { name: 'mySchedule' };
            try {
              this.dataPreferences = preferences.getPreferencesSync(this.context, options); // 将数据写入缓存的Preferences实例
              this.dataPreferences.putSync('schedule', this.scheduleData);
              // 通过flush将Preferences实例持久化
              this.dataPreferences.flush().catch(() => {
                hilog.error(0X0000, TAG, `Failed to flush preferences.`);
              });
              this.isSystemAddShow = false;
              this.getUIContext().getPromptAction().showToast({
                message: $r('app.string.calendar_switch_add_system_completed')
              });
            } catch (error) {
              hilog.error(0X0000, TAG, `Failed to save schedule data. Code: ${error.code}, message: ${error.message}`);
            }

          });
      }
      .width($r('app.string.calendar_switch_full_size'))
      .height($r('app.integer.calendar_switch_size_sixty'))
      .justifyContent(FlexAlign.SpaceBetween);

      Column() {
        TextInput({ placeholder: $r('app.string.calendar_switch_title') })
          .backgroundColor(Color.White)
          .height($r('app.integer.calendar_switch_size_forty_eight'))
          .onChange((value: string) => {
            this.title = value;
          });
        Divider()
          .width($r('app.string.calendar_switch_full_size'))
          .strokeWidth(STROKE_WIDTH)
          .opacity(OPACITY);
        TextInput({ placeholder: '地点' })
          .backgroundColor(Color.White)
          .height($r('app.integer.calendar_switch_size_forty_eight'))
          .onChange((value: string) => {
            this.location = value;
          });
        Divider()
          .width($r('app.string.calendar_switch_full_size'))
          .strokeWidth(STROKE_WIDTH)
          .opacity(OPACITY);
        Row() {
          Text('开始时间')
            .height($r('app.integer.calendar_switch_size_forty_eight'))
            .fontSize($r('app.integer.calendar_switch_size_sixteen'))
            .fontColor(Color.Gray);
          Text(this.scheduleStartTime)
            .fontSize($r('app.integer.calendar_switch_size_sixteen'));
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width($r('app.string.calendar_switch_full_size'))
        .padding({
          left: $r('app.integer.calendar_switch_size_sixteen'),
          right: $r('app.integer.calendar_switch_size_sixteen')
        })
        .onClick(() => {
          this.getUIContext().showDatePickerDialog({
            selected: this.startTime,
            showTime: true, // 是否展示时间项，true表示显示时间，false表示不显示时间。
            acceptButtonStyle: {
              // 设置确认按钮显示样式
              fontSize: $r('app.string.calendar_switch_button_style')
            },
            cancelButtonStyle: {
              // 设置取消按钮显示样式
              fontSize: $r('app.string.calendar_switch_button_style')
            },
            // 点击弹窗中的“确定”按钮时触发该回调。
            onDateAccept: (value: Date) => {
              // 格式化时间并保存
              this.startTime = value;
              this.scheduleStartTime = this.dateFormat.format(this.startTime);
            }
          });
        });

        Divider()
          .width($r('app.string.calendar_switch_full_size'))
          .strokeWidth(STROKE_WIDTH)
          .opacity(OPACITY);
        Row() {
          Text('结束时间')
            .height($r('app.integer.calendar_switch_size_forty_eight'))
            .fontSize($r('app.integer.calendar_switch_size_sixteen'))
            .fontColor(Color.Gray);
          Text(this.scheduleEndTime)
            .fontSize($r('app.integer.calendar_switch_size_sixteen'));
        }
        .onClick(() => {
          this.getUIContext().showDatePickerDialog({
            selected: this.endTime,
            showTime: true,
            acceptButtonStyle: {
              fontSize: $r('app.string.calendar_switch_button_style')
            },
            cancelButtonStyle: {
              fontSize: $r('app.string.calendar_switch_button_style')
            },
            onDateAccept: (value: Date) => {
              this.endTime = value;
              this.scheduleEndTime = this.dateFormat.format(this.endTime);
            }
          });
        })
        .justifyContent(FlexAlign.SpaceBetween)
        .width($r('app.string.calendar_switch_full_size'))
        .padding({
          left: $r('app.integer.calendar_switch_size_sixteen'),
          right: $r('app.integer.calendar_switch_size_sixteen')
        });

        Divider()
          .width($r('app.string.calendar_switch_full_size'))
          .strokeWidth(STROKE_WIDTH)
          .opacity(OPACITY);
        this.reminderTime();
      }
      .padding({
        top: $r('app.integer.calendar_switch_size_four'),
        bottom: $r('app.integer.calendar_switch_size_four'),
        left: $r('app.integer.calendar_switch_margin_size_twelve'),
        right: $r('app.integer.calendar_switch_margin_size_twelve')
      })
      .borderRadius($r('app.integer.calendar_switch_size_fourteen'))
      .backgroundColor(Color.White)
      .width($r('app.string.calendar_switch_full_size'));

      Column() {
        TextArea({ placeholder: $r('app.string.calendar_switch_describe') })
          .backgroundColor(Color.White)
          .height($r('app.string.calendar_switch_full_size'))
          .onChange((value: string) => {
            this.describe = value;
          });
      }
      .height($r('app.integer.calendar_switch_two_hundred_fifty'))
      .backgroundColor(Color.White)
      .padding({
        top: $r('app.integer.calendar_switch_size_four'),
        bottom: $r('app.integer.calendar_switch_size_four'),
        left: $r('app.integer.calendar_switch_margin_size_twelve'),
        right: $r('app.integer.calendar_switch_margin_size_twelve')
      })
      .borderRadius($r('app.integer.calendar_switch_size_fourteen'));
    }
    .height($r('app.string.calendar_switch_full_size'))
    .padding({
      top: $r('app.integer.calendar_switch_size_ten'),
      left: $r('app.integer.calendar_switch_size_twenty'),
      right: $r('app.integer.calendar_switch_size_twenty')
    })
    .width($r('app.string.calendar_switch_full_size'));
  }

  build() {
    // 添加日程按钮
    Image($r('app.media.plus'))
      .bindSheet($$this.isSystemAddShow, this.addScheduleInfo(), {
        height: $r('app.string.calendar_switch_full_size'),
        showClose: false,
      })
      .width('84px')
      .height('84px')
      .onClick(() => {
        // 初始化
        this.title = '';
        this.location = '';
        this.describe = '';
        this.reminderTimeIndex = 0;
        this.reminderTimeArray = [0];
        // 拉起添加日程页面
        this.isSystemAddShow = true;
        this.startTime = new Date();
        // 设置添加日程页面上显示的结束时间 = 开始时间 + 1h（60 * 60 * 1000）
        this.endTime.setTime(this.startTime.getTime() + 60 * 60 * 1000);
        // 格式化时间
        this.scheduleStartTime = this.dateFormat.format(this.startTime);
        this.scheduleEndTime = this.dateFormat.format(this.endTime);
      });
  }
}

@Observed
export class ScheduleInfo {
  title: string; // 标题
  location: string; // 地点
  startTime: Date; // 开始时间
  endTime: Date; // 结束时间
  describe: string; // 说明
  dateString: string; // 开始时间startTime里的年月日，如'2024/11/5'
  reminderTime: number[]; // 提醒时间

  constructor(title: string, location: string, startTime: Date, endTime: Date, describe: string,
    dateString: string, reminderTime: number[]) {
    this.title = title;
    this.location = location;
    this.startTime = startTime;
    this.endTime = endTime;
    this.describe = describe;
    this.dateString = dateString;
    this.reminderTime = reminderTime;
  }
}