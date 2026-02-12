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

import { EmailDetailNavHeader } from '../components/EmailDetailNavHeader';
import { EmailInfo, EmailInfoParam } from './Email';
import { BottomDialog } from '../components/BottomDialog';
import web_webview from '@ohos.web.webview';
import LazyDataSource from '../../business/viewModel/LazyDataSource';
import { hilog } from '@kit.PerformanceAnalysisKit';

export interface ItemInfo {
  image: string;
  title: string;
}

@Component
export struct EmailDetail {
  @Consume('pageInfos') pageInfos: NavPathStack;
  infoList: LazyDataSource<EmailInfo> = new LazyDataSource();
  index: number = 0;
  itemList: ItemInfo[] = [
    { image: 'app.media.reply', title: '回复' },
    { image: 'app.media.forward', title: '转发' },
    // {image:'app.media.group_',title:'群聊'},
    { image: 'app.media.delete', title: '删除' },
    { image: 'app.media.more', title: '更多' },
  ];
  controller: web_webview.WebviewController = new web_webview.WebviewController();
  //自定义弹窗
  dialogController: CustomDialogController | null = new CustomDialogController({
    builder: BottomDialog({}),
    autoCancel: true,
    offset: { dx: 0, dy: 0 },
    customStyle: true,
    alignment: DialogAlignment.Bottom,
  });

  // 在自定义组件即将析构销毁时将dialogControlle置空
  aboutToDisappear() {
    this.dialogController = null;
  }

  //底部按钮
  @Builder
  bottomItem(image: string, title: string, btnClick?: (() => void)) {
    Column() {
      Image($r(image))
        .width(20)
        .height(20)
        .margin({ top: 5, bottom: 5 });
      Text(title)
        .fontColor(Color.Gray)
        .fontSize(13)
        .margin({ bottom: 5 });
    }
    .onClick(() => {
      if (btnClick) {
        btnClick();
      }
      this.getUIContext().getPromptAction().showToast({
        message: '可自行添加模板',
        duration: AppStorage.get('dialogTime')
      });
    })
    .width('25%');
  }

  build() {
    NavDestination() {
      Column() {
        Column() {
          //头部
          EmailDetailNavHeader('详情', this.pageInfos, this.getUIContext());

          Scroll() {
            Column() {
              Row() {
                Text(this.infoList.getData(this.index).time)
                  .fontSize(12)
                  .fontColor(Color.Gray)
                  .width('100%')
                  .layoutWeight(1)
                  .margin({
                    left: $r('app.float.padding'),
                    right: $r('app.float.padding'),
                    top: $r('app.float.padding')
                  });
              };

              Flex({ justifyContent: FlexAlign.SpaceBetween }) {
                Row() {
                  Text('发件人：')
                    .fontSize(12)
                    .fontColor(Color.Gray)
                    .margin({
                      left: $r('app.float.padding'),
                      right: $r('app.float.padding'),
                      top: $r('app.float.padding')
                    });

                  Text(' ' + this.infoList.getData(this.index).sender + ' ')
                    .height(20)
                    .borderRadius(3)
                    .backgroundColor('#efefef');
                };

                Text('展开')
                  .fontColor('#1296db')
                  .margin({ right: $r('app.float.padding') });
              };

              Flex({ justifyContent: FlexAlign.SpaceBetween }) {
                Row() {
                  Text('收件人：')
                    .fontSize(12)
                    .fontColor(Color.Gray)
                    .margin({ left: $r('app.float.padding'), right: $r('app.float.padding') });

                  Text(' ' + 'menghaoran' + ' ')
                    .height(20)
                    .borderRadius(3)
                    .backgroundColor('#efefef');
                };

                Text('10人未显示')
                  .fontColor('#dddddd')
                  .fontSize(12)
                  .margin({ right: $r('app.float.padding') });

              }
              .margin({ top: $r('app.float.padding') });

              Row() {
                Text(this.infoList.getData(this.index).content);
              }
              .width('100%')
              .margin({ top: $r('app.float.padding') })
              .padding({ left: $r('app.float.margin'), right: $r('app.float.margin') });

            };
          };
        }
        .layoutWeight(1);

        Flex() {
          ForEach(this.itemList, (item: ItemInfo, index: number) => {
            this.bottomItem(item.image, item.title, () => {
              if (index === 3) {
                if (this.dialogController != null) {
                  this.dialogController.open();
                }
              }
            });
          });
        }
        .backgroundColor('#ececec')
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM]);
      }
      .width('100%')
      .height('100%');
    }
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      // 在NavDestination中能够拿到传来的NavPathInfo和当前所处的NavPathStack
      try {
        this.infoList = (ctx?.pathInfo?.param as EmailInfoParam).infoList;
        this.index = (ctx?.pathInfo?.param as EmailInfoParam).index;
      } catch (e) {
        hilog.error(0x0001, 'showToast error: %{public}s ', JSON.stringify(e));
      }
    });
  }
}