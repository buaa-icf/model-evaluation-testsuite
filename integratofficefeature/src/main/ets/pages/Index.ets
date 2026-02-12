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

import { scanBarcode, scanCore } from '@kit.ScanKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { SelectRegionPage } from '../mine/mainPage/SelectRegionPage';
import { InboxPage } from '../mail/mainPage/InboxPage';
import { InformationPage } from '../mine/mainPage/InformationPage';
import { CalendarPage } from '../business/mainPage/CalendarPage';
import { SignInPage } from '../business/mainPage/SignInPage';
import { EmailDetail } from '../mail/mainPage/EmailDetail';
import { EmailPage } from '../mail/mainPage/EmailPage';
import { ConversationDetail } from '../message/mainPage/ConversationDetail';
import { PersonalSet } from '../message/mainPage/PersonalSet';
import { MeetingPublish } from '../message/mainPage/MettingPublish';
import { CreateChatPage } from '../message/mainPage/CreateChatPage';
import { ToDoPage } from '../business/mainPage/ToDoPage';
import { WebPage } from '../business/mainPage/WebPage';
import { ConversationPage } from '../message/mainPage/ConversationPage';
import { Email } from '../mail/mainPage/Email';
import { BusinessPage } from '../business/mainPage/BusinessPage';

@Entry
@Component
struct Index {
  @State message: string = '消息';
  @State currentTabIndex: number = 0;
  @State bottom: number = 28;
  @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack();

  getTabBarColor(index: number, currentTabIndex: number): ResourceColor {
    return currentTabIndex === index ? $r('app.color.tab_choose_image') : $r('app.color.tab_un_image');
  }

  private TAG: string = '[DefaultScan]';

  @Builder
  PagesMap(name: string) {
    if (name === 'InformationPage') {
      InformationPage();
    } else if (name === 'CalendarPage') {
      CalendarPage();
    } else if (name === 'ClockInPage') {
      SignInPage();
    } else if (name === 'EmailDetail') {
      EmailDetail();
    } else if (name === 'EmailPage') {
      EmailPage();
    } else if (name === 'InboxPage') {
      InboxPage();
    } else if (name === 'ConversationDetail') {
      ConversationDetail();
    } else if (name === 'PersonalSet') {
      PersonalSet();
    } else if (name === 'meetingPublish') {
      MeetingPublish();
    } else if (name === 'CreateChatPage') {
      CreateChatPage();
    } else if (name === 'ToDoPage') {
      ToDoPage();
    } else if (name === 'WebPage') {
      WebPage();
    }
  }

  @Builder
  MenuBuilder() {
    if (this.message === '收件箱') {
      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
        Column() {
          Row() {
            Image($r('app.media.edit')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`写邮件`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.pageInfos.pushPathByName('EmailPage', null);
          });

          Row() {
            Image($r('app.media.screen')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`投影`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.scan'))
              .width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`扫一扫`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.ScanCode();
          });
        }.padding(5);
      }.width(100);
    } else if (this.message === '通讯录') {
      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
        Column() {
          Row() {
            Image($r('app.media.attenion')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`添加关注`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.people_two')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`添加外部人`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.screen')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`投影`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.scan'))
              .width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`扫一扫`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.ScanCode();
          });
        }.padding(5);
      }.width(120);
    } else if (this.message === '业务') {
      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
        Column() {
          Row() {
            Image($r('app.media.shop_')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`应用商店`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.edit_0')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`编辑卡片`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.screen')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`投影`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.getUIContext().getPromptAction().showToast({
              message: '可自行添加模板',
              duration: AppStorage.get('dialogTime')
            });
          });

          Row() {
            Image($r('app.media.scan'))
              .width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
            Text(`扫一扫`).fontSize(15);
          }
          .width('100%')
          .height(30)
          .onClick(() => {
            this.ScanCode();
          });
        }.padding(5);
      }.width(110);
    } else if (this.message === '消息') {
      this.MessageTitle();
    }
  }

  @Builder
  MessageTitle() {
    Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
      Column() {
        Row() {
          Image($r('app.media.conversation')).width(20).height(20).margin({ right: 5 });
          Text(`创建群聊`).fontSize(15);
        }
        .width('100%')
        .height(30)
        .justifyContent(FlexAlign.Center)
        .align(Alignment.Center)
        .onClick(() => {
          this.pageInfos.pushPath({ name: 'CreateChatPage' });
        });

        Row() {
          Image($r('app.media.video')).width(20).height(20).margin({ right: 5 });
          Text(`视频会议`).fontSize(15);
        }
        .width('100%')
        .height(30)
        .justifyContent(FlexAlign.Center)
        .align(Alignment.Center)
        .onClick(() => {
          this.pageInfos.pushPath({ name: 'meetingPublish' });
        });

        Row() {
          Image($r('app.media.scan_')).width(20).height(20).margin({ right: 5 });
          Text(`扫一扫`).fontSize(15);
        }
        .width('100%')
        .height(30)
        .justifyContent(FlexAlign.Center)
        .align(Alignment.Center)
        .onClick(() => {
          this.ScanCode();
        });
      }.padding(5);
    }.width(100);
  }

  @Builder
  BuildTabs(icon: Resource, title: ResourceStr, index: number) {
    Column() {
      Image(icon)
        .width($r('app.string.common_image_width'))
        .height($r('app.string.common_image_height'))
        .fillColor(this.getTabBarColor(index, this.currentTabIndex));
      Text(title)
        .fontSize($r('app.string.tab_text_size'))
        .lineHeight($r('app.string.tab_text_height'))
        .fontWeight(FontWeight.Regular)
        .fontColor(this.getTabBarColor(index, this.currentTabIndex));
    };
  }

  @Builder
  navigationTitle() {
    Row() {
      Text(this.message)
        .fontWeight(FontWeight.Bold);
    }.width('100%').justifyContent(FlexAlign.Center);
  }

  @Builder
  NavigationMenus() {
    Row() {
      Stack() {
        Image($r('app.media.plus'))
          .width('84px')
          .height('84px');
        Image($r('app.media.plus_back'))
          .width('140px')
          .height('140px');
      }
      .bindMenu(this.MenuBuilder());

      Stack() {
        Image($r('app.media.ic_public_more'))
          .width('84px')
          .height('84px');
        Image($r('app.media.plus_back'))
          .width('140px')
          .height('140px');
      }
      .margin({ left: '28px' })
      .padding({
        right: '56px'
      })
      .onClick(() => {
        this.pageInfos.pushPath({ name: 'PersonalSet' });
      });
    }
    .margin({
      top: 8
    });
  }

  build() {
    Navigation(this.pageInfos) {
      Column() {
        Column() {

          Tabs({ barPosition: BarPosition.End }) {
            TabContent() {
              ConversationPage();
            }
            .tabBar(this.BuildTabs($r('app.media.home'), $r('app.string.tab_bar_home'), 0))
            .backgroundColor(Color.White);

            TabContent() {
              Email();
            }
            .tabBar(this.BuildTabs($r('app.media.fortune'), $r('app.string.tab_bar_fortunes'), 1))
            .backgroundColor(Color.White);

            TabContent() {
              SelectRegionPage();
            }
            .tabBar(this.BuildTabs($r('app.media.life_filled'), $r('app.string.tab_bar_life'), 2))
            .backgroundColor(Color.White);

            TabContent() {
              BusinessPage();
            }
            .tabBar(this.BuildTabs($r('app.media.cards_filled'), $r('app.string.tab_bar_mine'), 3))
            .backgroundColor(Color.White);
          }
          .barWidth('100%')
          .backgroundColor($r('app.color.sixty_percent_white'))
          .backgroundImageSize(ImageSize.Contain)
          .scrollable(false)
          .onChange((index: number) => {
            this.currentTabIndex = index;
            switch (index) {
              case 0:
                this.message = '消息';
                break;
              case 1:
                this.message = '收件箱';
                break;
              case 2:
                this.message = '通讯录';
                break;
              case 3:
                this.message = '业务';
                break;
            }
          });

        }
        .width('100%');
      }
      .height('100%');
    }
    .hideToolBar(true)
    .navDestination(this.PagesMap)
    .title(this.message)
    .menus(this.NavigationMenus);

  }

  ScanCode() {
    // 定义扫码参数options
    let options: scanBarcode.ScanOptions = {
      scanTypes: [scanCore.ScanType.ALL], // 设置扫码类型，默认扫码ALL（全部码类型）
      enableMultiMode: true, // 是否开启多码识别，默认false。
      enableAlbum: true // 是否开启相册，默认true,  此参数只控制默认界面扫码能力中的相册扫码且只支持单码识别。
    };
    try {
      scanBarcode.startScanForResult(this.getUIContext().getHostContext(), options)
        .then((result: scanBarcode.ScanResult) => {
          // 收到扫码结果后返回
          // 处理扫码结果
          this.showScanResult(result);
        })
        .catch((error: BusinessError) => {
          hilog.error(0x0001, this.TAG, 'Promise error: %{public}s', JSON.stringify(error));
        });
    } catch (error) {
      hilog.error(0x0001, this.TAG, 'failReason: %{public}s', JSON.stringify(error));
    }
  }

  async showScanResult(result: scanBarcode.ScanResult) {
    if (result) {
      // 使用toast显示出扫码结果
      try {
        this.getUIContext().getPromptAction().showToast({
          message: JSON.stringify(result),
          duration: 5000
        });
      } catch (error) {
        hilog.error(0x0001, this.TAG, 'showToast error: %{public}s ', JSON.stringify(error));
      }
    }
  }
}