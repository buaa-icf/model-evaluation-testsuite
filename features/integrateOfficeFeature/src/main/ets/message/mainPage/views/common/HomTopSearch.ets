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

@Component
export struct HomeTopSearch {
  private TAG: string = '[DefaultScan]';
  @Consume('pageInfos') pageInfos: NavPathStack;
  @Prop picture: ResourceStr;

  build() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceAround, alignItems: ItemAlign.Center }) {
      Image(this.picture)
        .width('24vp')
        .height('24vp')
        .margin({ left: '12vp' })
        .onClick(() => {
          this.pageInfos.pushPath({ name: 'PersonalSet' });
        });

      Text('消息')
        .fontWeight(500)
        .fontSize('20fp')
        .width(300)
        .textAlign(TextAlign.Center)
        .fontColor(Color.White);

      Image($r('app.media.ic_public_add'))
        .width('24vp')
        .height('24vp')
        .margin({ right: '12vp' })
        .bindMenu(this.MenuBuilder);
    }
    .backgroundColor('#ff3a3843')
    .padding({ top: '36vp' })
    .width('100%')
    .height('100%');
  }

  @Builder
  MenuBuilder() {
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
        });
      }.padding(5);
    }.width(100);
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