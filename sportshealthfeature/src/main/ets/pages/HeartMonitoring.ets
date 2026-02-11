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
export struct HeartMonitoring {
  @State time: string[] = ['时', '日', '周', '月', '年'];
  @State check: number = 2;
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column() {
        Column() {
          Row() {
            ForEach(this.time, (item: string, index: number) => {
              Text(`${item}`)
                .borderRadius(5)
                .width('20%')
                .height('100%')
                .textAlign(TextAlign.Center)
                .backgroundColor(index === this.check ? Color.White : '')
                .onClick(() => {
                  this.check = index;
                });
            }, (index: number) => JSON.stringify(index));
          }
          .width('100%')
          .height(30)
          .justifyContent(FlexAlign.SpaceBetween)
          .backgroundColor('#e6e6e7')
          .margin({ top: 10 })
          .padding(2)
          .borderRadius(5);

          Text('今天')
            .width('100%')
            .margin({ top: 20, bottom: 30 })
            .fontWeight(500)
            .fontSize(16);

          Row() {
          }
          .height('25%');

          Row() {
            Text('最新')
              .fontSize(13);
            Text('75次/分')
              .fontSize(13);
          }
          .width('100%')
          .height(30)
          .backgroundColor('#e6e6e7')
          .padding({ left: 10, right: 10 })
          .borderRadius(10)
          .justifyContent(FlexAlign.SpaceBetween)
          .margin({ top: 30, bottom: 20 });

          Text('显示更多心率数据')
            .fontColor(Color.Blue)
            .fontSize(14)
            .margin({ bottom: 30 });
        }
        .backgroundColor(Color.White)
        .padding({ left: 15, right: 15 });

        Column() {
          Text('关于心率')
            .width('100%')
            .fontSize(18)
            .fontWeight(600);
          Text('心率是指正常人安静状态下每分钟心跳的次数，也叫安静心率，一般为60～100次/分，可因年龄、性别或其他生理因素产生个体差异。 一般来说，年龄越小，心率越快，老年人心跳比年轻人慢，女性的心率比同龄男性快，这些都是正常的生理现象。')
            .backgroundColor(Color.White)
            .width('100%')
            .padding(10)
            .borderRadius(10)
            .margin({ top: 10 });
        }
        .padding(20);
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#e6e6e7');
    }
    .title('心率')
    .padding({ top: this.topRectHeight })
    .size({ width: '100%', height: '100%' });
  }
}