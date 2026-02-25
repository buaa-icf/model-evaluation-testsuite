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

@Entry
@Component
export struct AppointmentHistory {
  @State time: string = '2024-06-12 10:20';
  @State serviceMan: string = '出行不便的老人';
  @State phone: string = '123456789';
  @State status: string = '已预约';
  @State cancel: string = '取消预约';
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  @Builder
  Title() {
    Flex() {
      Image($r('app.media.ic_back'))
        .height('10%')
        .aspectRatio(1)
        .width('10%')
        .onClick(() => {
          this.pageStack.pop();
        })

      Flex({ justifyContent: FlexAlign.Center }) {
        Text('预约历史记录')
          .fontSize(25)
      }
    }
  }

  @Builder
  History() {
    Flex({ direction: FlexDirection.Column }) {
      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween }) {
        Column() {
          Text('一号线').fontColor(Color.Blue)
          Text('xx站').fontColor(Color.Blue)
        }
        .height(50)

        Image($r('app.media.ic_crowd_state_arrow'))
          .height('50')
        Column() {
          Text('一号线').fontColor(Color.Blue)
          Text('xx站').fontColor(Color.Blue)
        }
        .height(50)
      }

      Flex() {
        Flex({ justifyContent: FlexAlign.Start }) {
          Text('预约时间：')
        }

        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.time)
        }
      }.padding({ bottom: 10, top: 20 })

      Flex() {
        Flex({ justifyContent: FlexAlign.Start }) {
          Text('人群类型：')
        }

        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.serviceMan)
        }
      }.padding({ bottom: 10 })

      Flex() {
        Flex({ justifyContent: FlexAlign.Start }) {
          Text('爱心预约热线：')
        }

        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.phone)
            .fontColor(Color.Blue)
        }
      }.padding({ bottom: 10 })

      Flex() {
        Flex({ justifyContent: FlexAlign.Start }) {
          Text('预约状态：')
        }

        Flex({ justifyContent: FlexAlign.End }) {
          Text(this.status)
            .fontColor(Color.Blue)
        }
      }.padding({ bottom: 100 })

      Flex({ justifyContent: FlexAlign.Center }) {
        Button(this.cancel, { type: ButtonType.Capsule })
      }

    }
    .margin({ top: 12, left: 8, right: 8 })
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        this.History()
      }
      .height('100%')
      .padding({
        top: this.topRectHeight,
        left: '8.00vp',
        right: '8.00vp',
        bottom: '8.00vp'
      })
      .margin('8.00vp')
    }.hideTitleBar(true)
  }
}