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

let navHeight: number = 44;

@Component
export struct EmailSendNavHeader {
  @Consume pageInfos: NavPathStack;
  private TAG: string = '[DefaultScan]';

  build() {
    Stack({ alignContent: Alignment.Top }) {
      //状态栏颜色
      Row() {
      }
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
      .width('100%')
      .height((AppStorage.get('statusHeight')))
      .backgroundColor(Color.Black);

      Row() {
        //左边按钮
        Row() {
          Text('取消')
            .fontColor(Color.White)
            .width(50)
            .height(30)
            // .margin({left:10})
            .textAlign(TextAlign.Center);
        }
        .height(navHeight)
        .width(50)
        .onClick(() => {
          this.pageInfos.pop();
        });

        //title
        Text('写邮件')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .maxLines(2)
          .wordBreak(WordBreak.BREAK_ALL)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .height(navHeight)
          .fontColor(Color.White);

        //右边按钮
        Row() {
          Text('发送')
            .fontColor(Color.Gray)
            .width(50)
            .height(30)
            // .margin({left:10})
            .textAlign(TextAlign.Center);
        }
        .height(navHeight)
        .width(50)
        .onClick(() => {
        });

      }
      .backgroundColor(Color.Black)
      .justifyContent(FlexAlign.Start)
      .alignItems(VerticalAlign.Center)
      .width('100%')
      .height(navHeight);
    };
  }
}

