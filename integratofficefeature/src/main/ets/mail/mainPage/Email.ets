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

//邮件
import LazyDataSource from '../../business/viewModel/LazyDataSource';
import { PageSearch } from '../../mine/components/PageSearch';

export interface EmailInfo {
  sender: string;
  content: string;
  time: string;
  isRecipient: Boolean; //是否是主送
}

export class EmailInfoParam {
  index: number = 0;
  infoList: LazyDataSource<EmailInfo> = new LazyDataSource();

  constructor(index_: number, infolist_: LazyDataSource<EmailInfo>) {
    this.index = index_;
    this.infoList = infolist_;
  }
}

@Component
export struct Email {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State infoList: LazyDataSource<EmailInfo> = new LazyDataSource();

  aboutToAppear(): void {
    this.infoList.pushArrayData([
      {
        sender: 'Lily',
        content: '邮件内容邮件内容邮件内容邮件内容邮件内容',
        time: '13:12',
        isRecipient: false
      },
      {
        sender: 'Smile',
        content: '8月20有画展，一起去不？',
        time: '12:42',
        isRecipient: false
      },
      {
        sender: 'Joye',
        content: `工作审批邮件`,
        time: '11:35',
        isRecipient: false
      },
      {
        sender: 'Tom',
        content: '会议结论邮件',
        time: '10:11',
        isRecipient: false
      }
    ]);
  }

  @Builder
  itemHead() {
    Column() {
      Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
        Row() {
          Image($r('app.media.search_')).width(15).height(15)
            .margin({ left: 10, right: 10 });
          Text('Search')
            .fontSize(14)
            .fontColor('#bfbfbf');
        }
        .margin({ left: $r('app.float.padding') })
        .borderRadius(18)
        .height(36)
        .width('85%')
        .backgroundColor('#efefef');

        Image($r('app.media.help_blue')).width(20).height(20)
          .margin({ right: $r('app.float.padding') });
      }
      .backgroundColor(Color.White)
      .height(46)
      .width('100%');

      Divider();
    };
  }

  build() {
    NavDestination() {
      Column() {
        PageSearch();
        List() {

          ListItemGroup() {
            LazyForEach(this.infoList, (item: EmailInfo, index: number) => {
              ListItem() {
                Column({ space: 10 }) {
                  Column({ space: 5 }) {
                    Flex({ justifyContent: FlexAlign.SpaceBetween }) {
                      Text(item.sender)
                        .fontSize(18)
                        .maxLines(1);

                      Row() {
                        Text('主送')
                          .backgroundColor('#efefef')
                          .fontColor('#aaaaaa')
                          .fontSize(12)
                          .width(40)
                          .height(20)
                          .borderRadius(3)
                          .textAlign(TextAlign.Center)
                          .visibility(item.isRecipient ? Visibility.Visible : Visibility.None);
                        Text(item.time).margin({ left: $r('app.float.padding') })
                          .fontColor('#aaaaaa')
                          .fontSize(12);
                      };
                    }
                    .margin({ top: 5 });

                    Text(item.content)
                      .width('100%')
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .maxLines(1)
                      .fontSize(15)
                      .fontColor('#aaaaaa');
                  }
                  .margin({ left: $r('app.float.padding'), right: $r('app.float.padding') });

                  Divider().color(Color.Gray).height(0.5).margin({ top: 5 }).width('95%');
                };
              }
              .onClick(() => {
                this.pageInfos.pushPathByName('EmailDetail', new EmailInfoParam(index, this.infoList));
              });
            });
          };
        }
        .sticky(StickyStyle.Header)
        .layoutWeight(1)
        .margin({
          left: '21px',
          right: '21px'
        });
      }
      .backgroundColor(Color.White)
      .width('100%')
      .height('100%');
    }
    .hideTitleBar(true);
  }
}