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

@Component
export struct CreateChatPage {
  @Consume('pageInfos') pageInfos: NavPathStack;

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Top }) {
        //状态栏颜色
        Row() {
        }
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
        .width('100%')
        .height((AppStorage.get('statusHeight')))
        .backgroundColor(Color.Black);

        Column() {
          Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceAround, alignItems: ItemAlign.Center }) {
            Text('取消')
              .fontSize(14)
              .fontWeight(500)
              .fontColor(Color.White)
              .onClick(() => {
                this.pageInfos.clear();
              });

            Text('选择联系人')
              .fontSize(16)
              .fontWeight(500)
              .width('75%')
              .textAlign(TextAlign.Center)
              .fontColor(Color.White);
            Text('完成')
              .fontSize(14)
              .fontWeight(500)
              .fontColor(Color.White)
              .onClick(() => {
                this.pageInfos.clear();
              });
          }
          .width('100%')
          .height(44)
          .backgroundColor(Color.Black);

          Stack({ alignContent: Alignment.Start }) {
            TextInput({ placeholder: '搜索' })
              .placeholderFont({
                size: '14vp',
                weight: FontWeight.Normal
              })
              .borderRadius(0)
              .placeholderColor('#99000000')
              .height('60vp')
              .fontSize('16fp')
              .padding({
                left: '48vp',
                right: '12vp'
              })
              .width('100%')
              .enableKeyboardOnFocus(false)
              .backgroundColor(Color.White)
              .caretColor('#007DFF');

            Image($r('app.media.mi_people'))
              .width('24vp')
              .height('24vp')
              .margin({ left: '12vp' });
          };

          Divider();

          Row() {
            Image($r('app.media.group'))
              .width('24vp')
              .height('24vp')
              .margin({ left: '12vp' });

            Text('面对面建群')
              .fontSize(13)
              .fontWeight(500)
              .margin({ left: 10 });
            Blank();
            Image($r('app.media.mi_ic_right_arrow'))
              .width(12)
              .height(12);
          }
          .padding({ top: 10, bottom: 10, right: 10 })
          .width('100%')
          .height(60)
          .backgroundColor(Color.White);
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#ffeaeef3');
      };
    }
    .hideTitleBar(true);
  }
}