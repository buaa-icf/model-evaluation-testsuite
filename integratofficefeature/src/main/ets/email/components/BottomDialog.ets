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

import { ItemInfo } from '../mainPage/EmailDetail';

@CustomDialog
export struct BottomDialog {
  controller?: CustomDialogController;
  itemList: ItemInfo[] = [
    { image: 'Inbox/1.png', title: '旗标' },
    { image: 'Inbox/0.png', title: '标记为未读' },
    { image: 'detail/2.png', title: '移动至' },
    { image: 'detail/3.png', title: '语音会议' },
    { image: 'detail/4.png', title: '翻译正文' },
    { image: 'detail/5.png', title: '设置免打扰' },
    { image: 'detail/6.png', title: '打印正文' },
    { image: 'detail/7.png', title: '分享正文' },
  ];

  build() {
    Column() {
      Grid() {
        ForEach(this.itemList, (item: ItemInfo) => {
          GridItem() {
            Column() {
              Column() {
                Image($rawfile(item.image)).width(30).height(30);
              }
              .justifyContent(FlexAlign.Center)
              .alignItems(HorizontalAlign.Center)
              .width(50)
              .height(50)
              .backgroundColor(Color.White)
              .borderRadius(25)
              .margin({ top: 10, bottom: 5 })
              .onClick(() => {
                this.getUIContext().getPromptAction().showToast({
                  message: '可自行添加模板',
                  duration: AppStorage.get('dialogTime')
                });
              });

              Text(item.title)
                .margin({ bottom: 10 })
                .fontSize(13);
            };
          };
        });
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .width('100%')
      .height(185)
      .backgroundColor('#ececec');

      Column() {
        Text('取消')
          .textAlign(TextAlign.Center)
          .backgroundColor(Color.White)
          .width('100%')
          .height(50);
        Row()
          .backgroundColor(Color.White)
          .width('100%')
          .height(AppStorage.get('bottomHeight'))
          .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM]);
      }
      .onClick(() => {
        if (this.controller) {
          this.controller.close();
        }
      });

    }
    .width('100%')
    .height(225)

    .transition(
      TransitionEffect.asymmetric(
        TransitionEffect.translate({ y: 40 }).animation({ duration: 500, curve: Curve.Sharp }),
        TransitionEffect.IDENTITY
      ));
  }
}