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

@CustomDialog
struct ReservationCustomDialog {
  controller?: CustomDialogController;

  build() {
    Column() {
      Text('预约成功！')
        .height('100vp')
    }
  }
}

@Entry
@Component
export struct Reservation {
  @State time: string = '2024-06-12 10:20';
  @State serviceMan: string = '出行不便的老人';
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  private start: string = '一号线-xx站';
  private end: string = '一号线-xx站';
  dialogController: CustomDialogController = new CustomDialogController({
    builder: ReservationCustomDialog()
  });

  @Builder
  Title() {
    Column() {
      Flex({ justifyContent: FlexAlign.SpaceBetween }) {
        Image($r('app.media.ic_back'))
          .height('10%')
          .aspectRatio(1)
          .width('10%')
          .onClick(() => {
            this.pageStack.pop();
          })

        Text('爱心预约')
          .fontSize(25)

        Text('预约历史')
          .fontSize(20)
          .height('100%')
          .onClick(() => {
            this.pageStack.pushPathByName('AppointmentHistory', null);
          })
      }
      .height('30vp')
      .width('100%')
      .margin({ bottom: '18vp' })
    }
    .width('100%')
    .padding({ top: '12vp', bottom: '12vp', left: '8' })
  }

  @Builder
  reservation() {
    Column() {
      Row() {
        Text('预约人姓名')
        TextInput({ placeholder: '请输入姓名' })
          .placeholderColor(Color.Grey)
          .borderRadius(0)
          .backgroundColor(Color.Transparent)
      }

      Row() {
        Text('预约人电话')
        TextInput({ placeholder: '请输入号码' })
          .placeholderColor(Color.Grey)
          .borderRadius(0)
          .backgroundColor(Color.Transparent)
      }

      Flex({ direction: FlexDirection.Row }) {
        Text('起始站')
          .width('100%')
        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.start)
            .width('100%')
          Image($r('app.media.novel_page_ad_arrow'))
            .height('100%')
            .aspectRatio(1)
            .width('24')
        }
      }
      .margin({ bottom: '6' })

      Flex({ direction: FlexDirection.Row }) {
        Text('目的站')
          .width('100%')
        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.end)
            .width('100%')
          Image($r('app.media.novel_page_ad_arrow'))
            .height('100%')
            .aspectRatio(1)
            .width('24')
        }
      }.margin({ bottom: '6vp' })

      Flex({ direction: FlexDirection.Row }) {
        Text('时间')
          .width('100%')
        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.time)
            .width('100%')
          Image($r('app.media.novel_page_ad_arrow'))
            .height('100%')
            .aspectRatio(1)
            .width('24')
        }
      }.margin({ bottom: '6vp' })

      Flex({ direction: FlexDirection.Row }) {
        Text('服务人群类型')
          .width('100%')
        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.serviceMan)
            .width('100%')
          Image($r('app.media.novel_page_ad_arrow'))
            .height('100%')
            .aspectRatio(1)
            .width('24')
        }
      }.margin({ bottom: '6vp' })

      Flex({ direction: FlexDirection.Column }) {
        Text('备注：')
          .width('100%')
        TextArea({ placeholder: '请填写备注信息' })
          .height('100')
      }
      .margin({ bottom: '6vp' })
      .height('50%')

    }
    .width('100%')
    .height('80%')
    .margin({ left: '12vp', right: '12vp' })
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        this.reservation()

        Button('预约')
          .width('100')
          .height('50')
          .margin({ bottom: '12vp' })
          .onClick(() => {
            this.dialogController.open();
          })
      }.padding({ top: this.topRectHeight })
    }.hideTitleBar(true)
  }
}

