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

@Component
export struct DeviceListPageOne {
  @Consume('pageStack') pageStack: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        Column() {
          Stack() {
            Image($r('app.media.img_19'))
              .width(328)
              .margin({ left: 0 })
              .height(56);
            Row()
              .width(50)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ left: -300 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pop();
              });

          }.margin({ top: 30 });

          Image($r('app.media.img_25')).width('140vp').height('48vp').margin({ top: 16, left: -1 });
          Stack() {
            Image($r('app.media.img_26')).width('340vp').height('64vp').margin({ top: 12, left: 10 });
            Row()
              .width(100)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ top: 28, left: 240 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pushPathByName('AddDeviceDemoOne', null);

              });
          };

          Stack() {
            Image($r('app.media.img_27')).width('340vp').height('64vp').margin({ top: 12, left: 10 });
            Row()
              .width(100)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ top: 28, left: 240 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pushPathByName('AddDeviceDemoOne', null);
              });
          };

          Stack() {
            Image($r('app.media.img_28')).width('340vp').height('64vp').margin({ top: 12, left: 10 });
            Row()
              .width(100)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ top: 28, left: 240 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pushPathByName('AddDeviceDemoOne', null);
              });
          };

          Stack() {
            Image($r('app.media.img_29')).width('340vp').height('64vp').margin({ top: 12, left: 10 });
            Row()
              .width(100)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ top: 28, left: 240 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pushPathByName('AddDeviceDemoOne', null);
              });
          };

          Stack() {
            Image($r('app.media.img_30')).width('340vp').height('64vp').margin({ top: 12, left: 10 });
            Row()
              .width(100)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ top: 28, left: 240 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pushPathByName('AddDeviceDemoOne', null);
              });
          };

          Stack() {
            Image($r('app.media.img_31')).width('340vp').height('64vp').margin({ top: 12, left: 10 });
            Row()
              .width(100)
              .height(50)
              .backgroundColor(Color.White)
              .margin({ top: 28, left: 240 })
              .opacity(0)
              .onClick(() => {
                this.pageStack.pushPathByName('AddDeviceDemoOne', null);
              });
          };

          Stack() {
            Image($r('app.media.img_33')).width('340vp').height('40vp').margin({ top: 84, left: 10 });
          };
        }
        .alignItems(HorizontalAlign.Start)
        .width('90%');
      }
      .height('100%')
      .width('100%')
      .backgroundColor('#f1f3f5');
    }
    .hideTitleBar(true);
  }
}