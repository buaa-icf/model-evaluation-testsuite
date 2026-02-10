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

import { sensor } from '@kit.SensorServiceKit';

@Component
export struct ListDemoOne {
  @State stepNum: number = 0;
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  aboutToAppear(): void {
    this.getPedometerData();
  }

  build() {
    Column() {
      Column() {
        Image($r('app.media.img_36'))
          .width(328)
          .height(56)
          .margin({ left: -10, top: this.topRectHeight });
        Stack() {
          Image($r('app.media.img_37'))
            .width('100%')
            .margin({ left: 0, top: 12 })
            .height(56);
          Row().width(100).height(30).margin({ left: -220 });
        };

        Stack() {
          Image($r('app.media.img_43'))
            .width('100%')
            .margin({ left: 0, top: 50 })
            .height(415);
          Column() {
            Stack() {
              Image($r('app.media.img_39'))
                .width(160)
                .margin({ left: 0, top: 16 })
                .height('102VP');
              Row().width(200).height(40).margin({ left: -5, top: -300 }).backgroundColor('#f1f3f5');
              Text('' + this.stepNum)
                .fontSize(40)
                .margin({ left: 23, top: -300 })
                .fontWeight(FontWeight.Bold)
                .width(100);
              Row().width(120).height(20).margin({ left: -5, top: -230 }).backgroundColor('#eaf4ec');
              Text('累计步数')
                .fontSize(15)
                .margin({ left: 38, top: -230 })
                .fontWeight(FontWeight.Bold)
                .width(100)
                .fontColor('#999999');
            };

            Image($r('app.media.img_40'))
              .width(216)
              .margin({ left: 0, top: 16 })
              .height(64);
          };
        };

        Image($r('app.media.img_41'))
          .width(328)
          .margin({ left: 0, top: 28 })
          .height(329);
      };

    }
    .height('100%')
    .width('100%')
    .backgroundColor('#f1f3f5');
  }

  getPedometerData() {
    let sensorCallback: (data: sensor.PedometerResponse) => void = (data: sensor.PedometerResponse) => {
      this.stepNum = data.steps ? data.steps : 0;
      this.onPedometer();
    };
    try {
      sensor.on(sensor.SensorId.PEDOMETER, sensorCallback, { interval: 10000000 });
    } catch (err) {
    }
  }

  onPedometer() {
    try {
      sensor.on(sensor.SensorId.PEDOMETER, (data: sensor.PedometerResponse) => {
        this.stepNum = data.steps ? data.steps : 0;
      }, { interval: 100000000 });
    } catch (error) {
    }
  }
}