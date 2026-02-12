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
export struct ConversationItem {
  private name?: string;
  private msg?: string;
  private time?: string;
  private icon?: Resource;

  build() {
    Column() {
      Flex({ alignItems: ItemAlign.Center, justifyContent: FlexAlign.SpaceBetween }) {
        Column() {
          Image(this.icon)
            .height('40vp')
            .width('40vp');
        }
        .width('50vp')
        .margin({ left: '24vp', right: '12vp', top: '5vp' });

        Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center }) {
          Text(this.name)
            .fontSize('16fp')
            .fontWeight('500')
            .lineHeight('21fp');
          Text(this.msg)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .fontSize('14fp')
            .fontWeight(400)
            .lineHeight('19fp')
            .fontColor(Color.Grey)
            .margin({ top: '24vp', bottom: '12vp' })
            .width('100%');
        }
        .margin({ left: '12vp' });


        Blank();
        Column() {
          Text(this.time)
            .fontWeight(400)
            .fontSize('12fp')
            .fontColor(Color.Grey)
            .width('60vp');
        }
        .flexBasis('auto')
        .margin({ left: '24vp', right: '12vp' });

      }
      .width('100%')
      .height(50)
      .padding({
        bottom: 10
      });

      Divider()
        .width('966px')
        .margin({
          bottom: 10,
          left: '210px'
        });
    };
  }
}