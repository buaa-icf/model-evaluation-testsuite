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

@Extend(TextInput)
function inputStyle() {
  .placeholderColor(Color.Grey)
  .height('48vp')
  .fontSize('16vp')
  .backgroundColor(Color.White)
  .borderRadius(0);
}

@Extend(Row)
function flexStyle() {
  .height('48vp')
  .width('100%')
  .margin({ bottom: '8vp' })
  .padding({ left: '16vp', right: '16vp' })
  .alignItems(VerticalAlign.Center)
  .backgroundColor(Color.White);
}

interface MessageRemindItem {
  name: string,
  checked: boolean
}

interface FormData {
  topic: string;
  selectedDate: string;
  startTime: string;
  endTime: string;
  selectRoom: number;
  othersAttendees?: string;
  hostess: number;
  attendees: Array<string>;
  department: string;
  meetingContent: string;
  messages: Array<MessageRemindItem>;
}

@Component
export struct MeetingPublish {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State meetingFormData: FormData = {
    topic: '',
    selectedDate: '2024-01-01',
    startTime: '00:00',
    endTime: '00:00',
    selectRoom: 0,
    hostess: 0,
    department: '',
    meetingContent: '',
    attendees: [],
    messages: [
      { name: '消息提醒他', checked: false },
      { name: '现在短信提醒', checked: false },
      { name: '会前10分钟提醒', checked: false },
      { name: '会前20分钟提醒', checked: false },
      { name: '会前30分钟提醒', checked: false },
    ],
  };
  meetingRoomList: Array<SelectOption> = [
    { value: '会议室1' },
    { value: '会议室2' },
    { value: '会议室3' },
  ];
  hostessList: Array<SelectOption> = [
    { value: '主持人1' },
    { value: '主持人2' },
    { value: '主持人3' },
  ];

  @Builder
  TitleBar() {
    Stack({ alignContent: Alignment.Top }) {
      //状态栏颜色
      Row() {
      }
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
      .width('100%')
      .height((AppStorage.get('statusHeight')))
      .backgroundColor(Color.Black);

      Row() {
        Image($r('app.media.ic_public_arrow_left')).width(32).height(32).aspectRatio(1)
          .onClick(() => {
            this.pageInfos.clear();
          });
        Text('发布会议')
          .fontSize('18vp')
          .width(320)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .textAlign(TextAlign.Center);
      }
      .height(44)
      .width('100%')
      .backgroundColor(Color.Black);
    };
  }

  // 会议提醒
  @Builder
  MessageRemind() {
    Scroll() {
      Row() {
        Column() {
          ForEach(this.meetingFormData.messages, (item: MessageRemindItem) => {
            Row() {
              Checkbox({ name: item.name })
                .select(item.checked)
                .shape(CheckBoxShape.CIRCLE)
                .onChange((value: boolean) => {
                  item.checked = value;
                });
              if (item.name) {
                Text(item.name)
                  .margin({ left: 10 })
                  .fontSize('16vp')
                  .fontColor(Color.Grey);
              }
            }.alignItems(VerticalAlign.Center);
          });
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start);

        Button('上传附件')
          .height(40)
          .fontSize('16vp')
          .height('38vp')
          .fontColor(Color.Grey)
          .backgroundColor(Color.White)
          .onClick(() => {
            // TODO
          });
      }
      .width('100%')
      .padding({ left: '16vp', right: '16vp' })
      .alignItems(VerticalAlign.Top)
      .justifyContent(FlexAlign.SpaceBetween)
      .backgroundColor('#EDEFF3');
    }
    .width('100%')
    .layoutWeight(1)
    .align(Alignment.Start)
    .scrollable(ScrollDirection.Vertical);
  }

  build() {
    NavDestination() {
      this.TitleBar();
      Scroll() {
        Column() {
          // 会议主题
          Row() {
            Text('会议主题')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            TextInput({ text: this.meetingFormData.topic, placeholder: '请输入会议主题' })
              .inputStyle();
          }
          .flexStyle()
          .margin({ top: '8vp', bottom: '8vp' });

          // 会议日期
          Row() {
            Text('会议日期')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            Row() {
              Text(this.meetingFormData.selectedDate)
                .fontSize('16vp')
                .margin({ left: '16px' })
                .textAlign(TextAlign.Center)
                .fontColor(Color.Grey)
                .layoutWeight(1);
              Image($r('app.media.ic_public_arrow_down_0')).width(24).height(24).aspectRatio(1);
            }.alignItems(VerticalAlign.Center)
            .layoutWeight(1)
            .justifyContent(FlexAlign.SpaceBetween)
            .onClick(() => {
              this.getUIContext().showDatePickerDialog({
                selected: new Date(this.meetingFormData.selectedDate),
                onDateAccept: (value: Date) => {
                  let m = `${value.getFullYear()}`;
                  if (value.getMonth() + 1 >= 10) {
                    m = `${m}-${value.getMonth() + 1}`;
                  } else {
                    m = `${m}-0${value.getMonth() + 1}`;
                  }
                  if (value.getDate() >= 10) {
                    m = `${m}-${value.getDate()}`;
                  } else {
                    m = `${m}-0${value.getDate()}`;
                  }
                  this.meetingFormData.selectedDate = m;
                },
              });
            });
          }
          .flexStyle();

          // 会议时间
          Row() {
            Row() {
              Text(this.meetingFormData.startTime)
                .fontSize('16vp')
                .textAlign(TextAlign.Center)
                .fontColor(Color.Grey)
                .layoutWeight(1);

              Image($r('app.media.ic_public_time')).width(24).height(24).aspectRatio(1);
            }
            .alignItems(VerticalAlign.Center)
            .width('calc(50% - 24vp)')
            .onClick(() => {
              this.getUIContext().showDatePickerDialog({
                selected: new Date(this.meetingFormData.selectedDate),
                showTime: true,
                onDateAccept: (value: Date) => {
                  // 通过Date的setFullYear方法设置按下确定按钮时的日期，这样当弹窗再次弹出时显示选中的是上一次确定的日期
                  this.meetingFormData.startTime = value.getHours().toString()
                    .padStart(2, '0') + ':' + value.getMinutes()
                    .toString()
                    .padStart(2, '0');
                },
                onCancel: () => {
                },
                onDateChange: (value: Date) => {
                }
              });
            });

            Text('至')
              .fontSize('16vp')
              .fontColor(Color.Grey);

            Row() {
              Text(this.meetingFormData.endTime)
                .fontSize('16vp')
                .textAlign(TextAlign.Center)
                .fontColor(Color.Grey)
                .layoutWeight(1);

              Image($r('app.media.ic_public_time')).width(24).height(24).aspectRatio(1);
            }
            .alignItems(VerticalAlign.Center)
            .width('calc(50% - 24vp)')
            .onClick(() => {
              this.getUIContext().showDatePickerDialog({
                selected: new Date(this.meetingFormData.selectedDate),
                showTime: true,
                onDateAccept: (value: Date) => {
                  // 通过Date的setFullYear方法设置按下确定按钮时的日期，这样当弹窗再次弹出时显示选中的是上一次确定的日期
                  this.meetingFormData.endTime = value.getHours()
                    .toString()
                    .padStart(2, '0') + ':' + value.getMinutes()
                    .toString()
                    .padStart(2, '0');
                },
                onCancel: () => {
                },
                onDateChange: (value: Date) => {
                }
              });
            });
          }
          .justifyContent(FlexAlign.SpaceAround)
          .flexStyle();

          // 会议室
          Row() {
            Text('会议室')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            Select(this.meetingRoomList)
              .selected(this.meetingFormData.selectRoom)
              .value('请选择会议室')
              .layoutWeight(1)
              .font({ size: 16, weight: 500 })
              .fontColor(Color.Grey)
              .selectedOptionFont({ size: 16, weight: FontWeight.Normal })
              .optionFont({ size: 16, weight: FontWeight.Normal });
          }
          .flexStyle();

          // 参会人员
          Row() {
            Text('参会人员')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            Row() {
              Text(this.meetingFormData.attendees.length > 0 ? this.meetingFormData.attendees.join(',') :
                '请选择参会人员')
                .fontSize('16vp').fontColor(Color.Grey)
                .margin({ left: 10 })
                .layoutWeight(1);

              Image($r('app.media.ic_public_add_norm')).width(24).height(24).aspectRatio(1)
                .onClick(() => {
                });
            }.layoutWeight(1);
          }
          .flexStyle();

          // 其他参会人员
          Row() {
            Text('其他参会人员')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            TextInput({ text: this.meetingFormData.othersAttendees, placeholder: '请输入其他参与人员' })
              .inputStyle();
          }
          .flexStyle();

          // 主持人
          Row() {
            Text('主持人')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            Select(this.hostessList)
              .selected(this.meetingFormData.selectRoom)
              .value('请选择主持人')
              .layoutWeight(1)
              .font({ size: 16, weight: 500 })
              .fontColor(Color.Grey);
          }
          .flexStyle();

          // 会议组织部门
          Row() {
            Text('会议组织部门')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            TextInput({ text: this.meetingFormData.department, placeholder: '请输入会议组织部门' })
              .inputStyle();
          }
          .flexStyle();

          // 消息提醒
          this.MessageRemind();

          Blank();

          // 会议内容
          Row() {
            Text('会议内容')
              .fontSize('16vp')
              .fontWeight(FontWeight.Bold);

            TextInput({ text: this.meetingFormData.meetingContent, placeholder: '' })
              .inputStyle();
          }
          .flexStyle()
          .height('48vp')
          .margin({ top: '8vp' });

          Divider()
            .height('1px')
            .color(Color.Grey);

          // 发布会议
          Button('发布会议', { type: ButtonType.Normal })
            .borderRadius(0)
            .fontColor('#ff1b0b64')
            .backgroundColor(Color.White)
            .width('100%')
            .height('40vp')
            .onClick(() => {
              AppStorage.setOrCreate('meetingFormData', this.meetingFormData.selectedDate);
              // 提交表单内容
              this.pageInfos.clear();
            })
            .padding({ bottom: '12vp' });
        }
        .height('100%');
      }.layoutWeight(1)
      .width('100%')
      .align(Alignment.Start)
      .scrollable(ScrollDirection.Vertical);
    }
    .hideTitleBar(true)
    .height('100%')
    .backgroundColor('#EDEFF3');
  }
}