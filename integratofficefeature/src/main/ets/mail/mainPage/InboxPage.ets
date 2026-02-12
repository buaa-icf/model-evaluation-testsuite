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

import { ItemInfo } from './EmailDetail';

@Component
export struct InboxPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State showInbox: boolean = true;
  itemList: ItemInfo[] = [
    { image: 'Inbox/0.png', title: '未读' },
    { image: 'Inbox/1.png', title: '旗标' },
    { image: 'Inbox/2.png', title: '收件箱' },
    { image: 'Inbox/3.png', title: '草稿' },
    { image: 'Inbox/4.png', title: '已发送' },
    { image: 'Inbox/5.png', title: '发件箱' },
    { image: 'Inbox/6.png', title: '已删除邮件' },
    { image: 'Inbox/7.png', title: '垃圾邮件' },
  ];

  build() {
    NavDestination() {

      Column() {

        this.header();

        List() {
          ForEach(this.itemList, (item: ItemInfo, index: number) => {
            ListItem() {
              Column() {
                Row().width('100%').height(index === 0 || index === 2 ? 10 : 1).backgroundColor('#efefef');

                if (index === 2) {
                  if (this.showInbox) {
                    Row() {
                      Row() {
                        Image($rawfile('Inbox/up.png')).width(20).height(20)
                          .margin({ left: 10 });
                      }.width(40).height(30)
                      .onClick(() => {
                        this.showInbox = !this.showInbox;
                      });

                      Image($rawfile(item.image)).width(30).height(30);
                      Text(item.title)
                        .margin({ left: 10 })
                        .fontSize(18);
                    }
                    .margin({ top: 5, bottom: 5 })
                    .width('100%');

                    Row() {
                      Image($rawfile('Inbox/10.png'))
                        .width(30)
                        .height(30)
                        .margin({ left: 80 })
                        .responseRegion({
                          x: -10,
                          y: -10,
                          width: 100,
                          height: 100
                        })
                        .hitTestBehavior(HitTestMode.Block);

                      Text('外部邮件')
                        .margin({ left: 10 })
                        .fontSize(18);
                    }
                    .margin({ top: 5, bottom: 5 })
                    .width('100%');

                    Row() {
                      Image($rawfile('Inbox/10.png')).width(30).height(30)
                        .margin({ left: 80 });
                      Text('系统&待办')
                        .margin({ left: 10 })
                        .fontSize(18);
                    }
                    .margin({ top: 5, bottom: 5 })
                    .width('100%');
                  } else {
                    Row() {
                      Row() {
                        Image($rawfile('Inbox/down.png')).width(20).height(20)
                          .margin({ left: 10 });
                      }.width(40).height(30)
                      .onClick(() => {
                        this.showInbox = !this.showInbox;
                      });

                      Image($rawfile(item.image)).width(30).height(30);
                      Text(item.title)
                        .margin({ left: 10 })
                        .fontSize(18);
                    }
                    .margin({ top: 5, bottom: 5 })
                    .width('100%');
                  }

                } else {
                  Row() {
                    Image($rawfile(item.image)).width(30).height(30)
                      .margin({ left: $r('app.float.padding') });
                    Text(item.title)
                      .margin({ left: 10 })
                      .fontSize(18);
                  }
                  .margin({ top: 5, bottom: 5 })
                  .width('100%');
                }
              }
              .onClick(() => {
                this.pageInfos.pop();
              });
            };
          });
        }
        .width('100%')
        .height('100%')
        .backgroundColor(Color.White);

        // .transition(TransitionEffect.OPACITY.animation({ duration: 250, curve: Curve.Ease }))
      }
      .width('100%')
      .height('100%');

    }
    .hideTitleBar(true)
    .mode(NavDestinationMode.DIALOG); // 页面类型为dialog
  }

  @Builder
  header() {
    Stack({ alignContent: Alignment.Top }) {
      //状态栏颜色
      Row() {
        //左边按钮
        Row() {
          Text('取消')
            .fontColor(Color.White)
            .width(50)
            .height(30)
            .textAlign(TextAlign.Center);
        }
        .height(44)
        .width(50)
        .onClick(() => {
          this.pageInfos.pop();
        });

        //title
        Text('收件箱')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .maxLines(2)
          .wordBreak(WordBreak.BREAK_ALL)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .height(44)
          .fontColor(Color.White);

        //右边按钮
        Row() {
          Text('编辑')
            .fontColor(Color.White)
            .width(50)
            .height(30)
            .textAlign(TextAlign.Center);
        }
        .height(44)
        .width(50)
        .onClick(() => {
        });
      }
      .backgroundColor(Color.Black)
      .justifyContent(FlexAlign.Start)
      .alignItems(VerticalAlign.Center)
      .width('100%')
      .height(44);
    };
  }
}