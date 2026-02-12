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

import reminderAgent from '@ohos.reminderAgentManager';
import notification from '@ohos.notificationManager';
import Logger from 'dfx/src/main/ets/components/Logger';
import { common } from '@kit.AbilityKit';

class ReminderItem {
  id: number = 0;
  hour: number = 0;
  minute: number = 0;
}

/**
 * Base on ohos reminder agent service
 */
export default class ReminderService {
  /**
   * open notification permission
   */
  public openNotificationPermission(content: common.UIAbilityContext) {
    notification.requestEnableNotification(content).then(() => {
      Logger.info('Enable notification success');
    }).catch((err: Error) => {
      Logger.error('Enable notification failed because ' + JSON.stringify(err));
    });
  }

  /**
   * Adding and modifying alarm reminders
   *
   * @param alarmItem ReminderItem
   * @param callback callback
   */
  public addReminder(alarmItem: ReminderItem, callback?: (reminderId: number) => void) {
    let reminder = this.initReminder(alarmItem);
    Logger.info('addReminder @' + alarmItem.hour + ':' + alarmItem.minute);
    reminderAgent.publishReminder(reminder, (err, reminderId: number) => {
      if (callback != null) {
        callback(reminderId);
      }
      if (err) {
        Logger.error('publishReminder message ' + JSON.stringify(err));
      }
    });
  }

  /**
   * Adding and modifying alarm reminders
   *
   * @param reminderId number
   */
  public deleteReminder(reminderId: number) {
    reminderAgent.cancelReminder(reminderId);
  }

  private initReminder(item: ReminderItem): reminderAgent.ReminderRequestAlarm {
    let date: Date = new Date();
    let hours: number = date.getHours();
    let minutes: number = date.getMinutes();
    return {
      reminderType: 2, // 提醒类型为闹钟类型
      hour: item.hour, // 指明提醒的目标时刻
      minute: item.minute, // 指明提醒的目标分钟
      ringDuration: 300,
      snoozeTimes: 3,
      daysOfWeek: [], // 指明每周哪几天需要重复提醒
      actionButton: [// 设置弹出的提醒通知信息上显示的按钮类型和标题
        {
          title: '关闭',
          type: reminderAgent.ActionButtonType.ACTION_BUTTON_TYPE_CLOSE
        },
        {
          title: '稍后提醒',
          type: reminderAgent.ActionButtonType.ACTION_BUTTON_TYPE_SNOOZE
        },
      ],
      wantAgent: {
        // 点击提醒通知后跳转的目标UIAbility信息
        pkgName: 'com.example.temp_demo',
        abilityName: 'EntryAbility'
      },
      // maxScreenWantAgent: { // 全屏显示提醒到达时自动拉起的目标UIAbility信息
      //   pkgName: 'com.example.temp_demo',
      //   abilityName: 'EntryAbility'
      // },
      title: '待办', // 指明提醒标题
      content: '您有一个待办事项', // 指明提醒内容
      expiredContent: 'this reminder has expired', // 指明提醒过期后需要显示的内容
      snoozeContent: 'remind later', // 指明延迟提醒时需要显示的内容
      notificationId: 99, // 指明提醒使用的通知的ID号，相同ID号的提醒会覆盖
      slotType: notification.SlotType.SOCIAL_COMMUNICATION // 指明提醒的Slot类型
    };
  }
};