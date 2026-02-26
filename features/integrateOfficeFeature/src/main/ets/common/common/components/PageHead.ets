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

let navHeight: number = 44;

@Component
export struct PageHead {
  @Prop selectedDate: string;
  @Consume pageInfos: NavPathStack;
  titleClick?: () => void;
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
          Image($r('app.media.account'))
            .width(30)
            .height(30)
            .margin({ left: 10 })
            .onClick(() => {
              this.pageInfos.pushPath({ name: 'PersonalSet' });
            });
        }
        .height(navHeight)
        .width(50);

        //title
        Text(this.selectedDate)
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .maxLines(2)
          .wordBreak(WordBreak.BREAK_ALL)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .height(navHeight)
          .fontColor(Color.White)
          .onClick(() => {
            if (this.titleClick) {
              this.titleClick();
            }
          });
        //右边按钮
        Row() {
          Image($r('app.media.add'))
            .width(30)
            .height(30)
            .margin({ right: 10 });
        }
        .justifyContent(FlexAlign.End)
        .height(navHeight)
        .width(50)
        .bindMenu(this.MenuBuilder());

      }
      .backgroundColor(Color.Black)

      .justifyContent(FlexAlign.Start)
      .alignItems(VerticalAlign.Center)
      .width('100%')
      .height(navHeight);
    };
  }

  @Builder
  MenuBuilder() {
    if (this.selectedDate === '收件箱') {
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
    } else if (this.selectedDate === '通讯录') {
      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
        Column() {
          Row() {
            Image($r('app.media.attention_star')).width(20).height(20).margin({ left: $r('app.float.padding'), right: 5 });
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
    } else if (this.selectedDate === '业务') {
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
    } else if (this.selectedDate === '消息') {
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

  ScanCode() {
    // 定义扫码参数options
    let options: scanBarcode.ScanOptions = {
      scanTypes: [scanCore.ScanType.ALL], // 设置扫码类型，默认扫码ALL（全部码类型）
      enableMultiMode: true, // 是否开启多码识别，默认false。
      enableAlbum: true // 是否开启相册，默认true,  此参数只控制默认界面扫码能力中的相册扫码且只支持单码识别。
    };
    if (canIUse("SystemCapability.Multimedia.Scan.ScanBarcode")) {
      try {
        scanBarcode.startScanForResult(this.getUIContext().getHostContext(), options)
          .then((result: scanBarcode.ScanResult) => {
            // 收到扫码结果后返回
            hilog.info(0x0001, this.TAG, 'Promise scan result: %{public}s', JSON.stringify(result));
            // 处理扫码结果
            this.showScanResult(result);
          })
          .catch((error: BusinessError) => {
            hilog.error(0x0001, this.TAG, 'Promise error: %{public}s', JSON.stringify(error));
          });
      } catch (error) {
        hilog.error(0x0001, this.TAG, 'failReason: %{public}s', JSON.stringify(error));
      }
    } else {
      this.getUIContext().getPromptAction().showToast({
        message: '当前设备不支持扫码功能',
        duration: 3000
      });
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

