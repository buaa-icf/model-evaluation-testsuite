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

import BusinessConstants from '../common/BusinessConstants';
import { ToDoInfo, toDoInfoList } from '../viewModel/ToDoInfo';
import { NavInfo } from '../common/NavInfo';
import LazyDataSource from '../viewModel/LazyDataSource';

@Component
export struct ToDoPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State imageWH: number = 24;

  @Builder
  ListItemBuilder(item: ToDoInfo) {
    Row() {
      Image(item.img)
        .width(20)
        .height(20)
        .margin({
          right: 10
        });
      Column() {
        Text(item.title);
        Row() {
          Text(item.detail)
            .fontSize(12)
            .fontColor('#999999');
          Text(item.time)
            .fontSize(12)
            .fontColor('#999999');
        }
        .width(BusinessConstants.FULL_WIDTH)
        .justifyContent(FlexAlign.SpaceBetween)
        .margin({
          top: 5
        });
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start);
    }
    .width(BusinessConstants.FULL_WIDTH)
    .padding(10)
    .onClick(() => {
      let url: string = 'WebPage';
      let params = new NavInfo('', JSON.stringify(item));
      this.pageInfos.pushPathByName(url, params);
    });
  }

  @Builder
  NavDestinationHeaderBuilder() {
    Stack({ alignContent: Alignment.Top }) {
      //状态栏颜色
      Row() {
      }
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
      .width('100%')
      .height((AppStorage.get('statusHeight')))
      .backgroundColor(Color.Black);

      Row() {
        Row() {
          Image($r('app.media.arrow'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White)
            .rotate({
              x: 0,
              y: 0,
              z: 1,
              centerX: '50%',
              centerY: '50%',
              angle: 180
            })
            .onClick(() => {
              this.pageInfos.pop();
            });
          Image($r('app.media.kefu'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White);
        };

        Text('待办审批')
          .fontColor(Color.White);
        Row() {
          Image($r('app.media.more_2'))
            .width(this.imageWH)
            .height(this.imageWH)
            .fillColor(Color.White);
        };

      }
      .backgroundColor(Color.Black)
      .zIndex(100)
      .padding({
        left: 10,
        right: 10
      })
      .justifyContent(FlexAlign.SpaceBetween)
      .height(44)
      .width(BusinessConstants.FULL_WIDTH);
    };
  }

  private data: LazyDataSource<ToDoInfo> = new LazyDataSource<ToDoInfo>();

  aboutToAppear() {
    toDoInfoList.forEach(item => {
      this.data.pushData(item);
    });
  }

  build() {
    NavDestination() {
      Column() {
        this.NavDestinationHeaderBuilder();
        List() {
          LazyForEach(this.data, (item: ToDoInfo, index: number) => {
            ListItem() {
              this.ListItemBuilder(item);
            };

          }, (item: ToDoInfo, index: number) => index + JSON.stringify(item));
        }
        .divider({ strokeWidth: 1, color: '#eeeeee' });

      }
      .width(BusinessConstants.FULL_WIDTH)
      .height(BusinessConstants.FULL_HEIGHT);
    }
    .width(BusinessConstants.FULL_WIDTH)
    .height(BusinessConstants.FULL_HEIGHT)
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      // 在NavDestination中能够拿到传来的NavPathInfo和当前所处的NavPathStack
      try {
      } catch (e) {
      }
    });

  }
}
