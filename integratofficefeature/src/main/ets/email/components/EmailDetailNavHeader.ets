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
let imageWidth: number = 40;

@Builder
export function EmailDetailNavHeader(title: string, pageInfos: NavPathStack, uiContent: UIContext) {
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
        Image($r('app.media.back'))
          .width(30)
          .height(30)
          .margin({ left: 10 })
          .objectFit(ImageFit.None);
      }
      .height(navHeight)
      .width(imageWidth)
      .onClick(() => {
        pageInfos.pop();
      });

      Row() {
        Image($r('app.media.help'))
          .width(30)
          .height(30)
          .margin({ left: 10 })
          .objectFit(ImageFit.None)
          .onClick(() => {
            uiContent.getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });
      }
      .height(navHeight)
      .width(imageWidth);

      //title
      Text(title)
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .maxLines(2)
        .wordBreak(WordBreak.BREAK_ALL)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .height(navHeight)
        .fontColor(Color.White);

      //向上
      Row() {
        Image($r('app.media.up'))
          .width(30)
          .height(30)
          .margin({ right: 10 })
          .objectFit(ImageFit.None);

      }
      .justifyContent(FlexAlign.End)
      .height(navHeight)
      .width(imageWidth);

      //向下
      Row() {
        Image($r('app.media.down'))
          .width(30)
          .height(30)
          .margin({ right: 10 })
          .objectFit(ImageFit.None);

      }
      .justifyContent(FlexAlign.End)
      .height(navHeight)
      .width(imageWidth);

    }
    .backgroundColor(Color.Black)
    .justifyContent(FlexAlign.Start)
    .alignItems(VerticalAlign.Center)
    .width('100%')
    .height(navHeight);
  };

}