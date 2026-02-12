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

import { CommonConstants } from '../../common/constants/CommonConstants';
import { RouteMap } from '../../common/constants/RouteMap';
import { Banner } from '../view/common/Banner';
import { ModuleEntry } from '../view/common/ModuleEntry';
import { Shoot } from '../view/common/Shoot';

@Builder
export function HomePageBuilder(name: string, param: Object) {
  HomePage();
}

@Component
export struct HomePage {
  @Consume('pageRouter') pageRouter: NavPathStack;

  build() {
    NavDestination() {
      Scroll() {
        Column() {
          Stack({ alignContent: Alignment.Bottom }) {
            Stack({ alignContent: Alignment.TopEnd }) {
              Banner();
              Image($r('app.media.mine'))
                .width(30)
                .margin({ right: 20, top: 40 })
                .onClick(() => {
                  this.pageRouter.pushPathByName(RouteMap.MINE_PAGE, '');
                });
            };

            Column() {
              Shoot()
                .margin({ bottom: CommonConstants.COMMON_PADDING });
              ModuleEntry();
            }
            .padding(CommonConstants.COMMON_PADDING)
            .backgroundColor(CommonConstants.BACKGROUND_COLOR_WHITE)
            .borderRadius(CommonConstants.BUTTON_GROUP_BORDER_RADIUS)
            .width(`calc(${CommonConstants.FULL_WIDTH} - ${CommonConstants.BUTTON_GROUP_MARGIN})`)
            .offset({ y: 100 });
          };
        }
        .width(CommonConstants.FULL_WIDTH)
        .height(CommonConstants.FULL_HEIGHT)
        .backgroundColor(CommonConstants.BACKGROUND_COLOR)
        .alignItems(HorizontalAlign.Start);
      };
    }
    .hideTitleBar(true);
  }
}
