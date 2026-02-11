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

import { InfoItem, mineInfoList } from '../model/Mine';

@Component
export struct ListInfo {
  @Consume('pageStack') pageStack: NavPathStack;

  build() {
    NavDestination() {
      Scroll() {
        List() {
          ForEach(mineInfoList, (item: InfoItem) => {
            ListItem() {
              Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
                Text(item.title).fontSize($r('app.float.default_16')).height($r('app.float.default_40'));
                Image($r('app.media.ic_right_grey'))
                  .objectFit(ImageFit.Contain)
                  .height($r('app.float.default_12'))
                  .width($r('app.float.default_7'));
              }
              .onClick(() => {
                if (item.id === '4') {
                  this.pageStack.pushPathByName('SetPage', null);
                } else if (item.id === '9') {
                  this.pageStack.pushPathByName('MessagePage', null);
                } else if (item.id === '5') {
                  this.pageStack.pushPathByName('MyselfPage', null);
                } else if (item.id === '12') {
                  this.pageStack.pushPathByName('HealthReport', null);
                } else if (item.id === '13') {
                  this.pageStack.pushPathByName('HeartMonitoring', null);
                } else if (item.id === '1') {
                  this.pageStack.pushPathByName('DeviceListPageOne', null);
                }
              });
            }
            .backgroundColor($r('app.color.white'))
            .margin({
              left: $r('app.float.default_24'),
              right: $r('app.float.default_24')
            })
            .height($r('app.float.default_48'))
            .border({
              width: { bottom: $r('app.float.default_1') },
              color: $r('app.color.borderColor')
            });
          }, (item: InfoItem) => JSON.stringify(item));
        }
        .border({
          radius: {
            topLeft: $r('app.float.default_24'),
            topRight: $r('app.float.default_24')
          }
        })
        .backgroundColor($r('app.color.white'))
        .flexGrow(1)
        .clip(true);
      }
      .scrollBar(BarState.Off);
    }
    .hideTitleBar(true);
  }
}