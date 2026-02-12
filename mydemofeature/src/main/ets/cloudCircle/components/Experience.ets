/*
 *   Copyright (c) 2025 Huawei Device Co., Ltd.
 *   Licensed under the Apache License, Version 2.0 (the "License");
 *   you may not use this file except in compliance with the License.
 *   You may obtain a copy of the License at
 *
 *       http://www.apache.org/licenses/LICENSE-2.0
 *
 *   Unless required by applicable law or agreed to in writing, software
 *   distributed under the License is distributed on an "AS IS" BASIS,
 *   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *   See the License for the specific language governing permissions and
 *   limitations under the License.
 */

import { CommonConstants, FriendCircleList, FriendCircleObj, LazyDataSource, TopicListItemComp } from '../../common/Index';
import { JSON } from '@kit.ArkTS';

@Component
export struct ExperienceComp {
  @State experienceList: LazyDataSource<FriendCircleObj> = new LazyDataSource();

  aboutToAppear(): void {
    this.experienceList.pushArrayData(FriendCircleList);
  }

  build() {
    List({ space: CommonConstants.PADDING }) {
      ListItem() {
        Column({ space: CommonConstants.PADDING / 2 }) {
          Text(`都是姐妹们分享的实用经验~`)
            .fontSize(CommonConstants.FONT_SIZE_12)
          Text('如果您也想分享，可以发帖分享呦！').fontSize(CommonConstants.FONT_SIZE_12)
          Text('下面是所有经验，希望可以给您带来帮助')
            .fontSize(CommonConstants.FONT_SIZE_12)
            .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
        }
        .alignItems(HorizontalAlign.Start)
      }

      LazyForEach(this.experienceList, (item: FriendCircleObj) => {
        ListItem() {
          TopicListItemComp({
            itemData: item,
            isTime: true,
            isCircle: true
          })
        }
      })
    }
    .scrollBar(BarState.Off)
    .padding(CommonConstants.PADDING)
    .width(CommonConstants.FULL_WIDTH)
    .height(CommonConstants.FULL_HEIGHT)
  }
}


