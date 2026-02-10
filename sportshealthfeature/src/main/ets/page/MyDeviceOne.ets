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

import { HashMap } from '@kit.ArkTS';
import { ble } from '@kit.ConnectivityKit';

@Component
export struct MyDeviceOne {
  @StorageLink('connectedDeviceMap') connectedDeviceMap: HashMap<string, ble.ScanResult> = new HashMap();
  @StorageLink('deviceList') deviceList: Array<string> = [];
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @Consume('pageStack') pageStack: NavPathStack;
  @Consume('tabHeight') tabHeight: number;
  pathStack: NavPathStack = new NavPathStack();

  aboutToAppear(): void {
    this.tabHeight = 0;
  }

  build() {
    NavDestination() {
      Column() {
        Stack() {
          Image($r('app.media.img_19'))
            .width(350)
            .margin({ left: 0 });
          Row()
            .width(50)
            .height(50)
            .backgroundColor(Color.White)
            .margin({ left: -300 })
            .opacity(0)
            .onClick(() => {
              this.tabHeight = 40;
              this.pageStack.pop();
            });
        }.margin({ top: this.topRectHeight });

        Row() {
          Image($r('app.media.img_20'))
            .width('200vp');
        }.margin({ top: 39 });

        Image($r('app.media.img_21')).width('219.66vp').height('260vp').margin({ top: 52 });
        Image($r('app.media.img_22')).width('192vp').height('40vp').margin({ top: 48 })
          .onClick(() => {
            this.pageStack.pushPathByName('AddDeviceDemoOne', null);
          });
        Image($r('app.media.img_23')).width('328vp').height('56vp').margin({ top: 24 });
      }
      .height('100%')
      .width('100%')
      .backgroundColor('#f1f3f5');
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    });
  }
}