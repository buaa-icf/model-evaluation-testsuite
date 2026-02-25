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

import {
  SearchInputComp,
  CommonConstants,
  FriendCircleObj,
  FriendCircleList,
  LazyDataSource,
  GroupData,
  GroupList,
  TopicListItemComp
} from '../../common/Index';

@Component
export struct SquareComp {
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;
  @State squareList: LazyDataSource<FriendCircleObj> = new LazyDataSource();
  @State groupList: LazyDataSource<GroupData> = new LazyDataSource();

  aboutToAppear(): void {
    this.squareList.pushArrayData(FriendCircleList);
    this.groupList.pushArrayData(GroupList);
  }

  @Builder
  groupBuilder() {
    Scroll() {
      Flex({ justifyContent: FlexAlign.SpaceEvenly }) {
        LazyForEach(this.groupList, (item: GroupData) => {
          Column({ space: CommonConstants.PADDING }) {
            Image(item.image)
              .height(45).width(45)
              .borderRadius(20)
            Text(item.title)
              .fontSize(CommonConstants.FONT_SIZE_12)
          }
          .margin({ left: CommonConstants.PADDING, right: CommonConstants.PADDING })
        }, (item: GroupData) => item.title)
      }
      .width(this.breakPoint === CommonConstants.BREAK_POINT_SM ? 'auto' : CommonConstants.FULL_WIDTH)
    }
    .width(CommonConstants.FULL_WIDTH)
    .scrollable(ScrollDirection.Horizontal)
    .scrollBar(BarState.Off)
  }

  build() {
    Scroll() {
      Column({ space: CommonConstants.PADDING }) {
        Row() {
          SearchInputComp({ placeholderText: '孕吐' })
        }

        Image($r('app.media.banner03'))
          .width(CommonConstants.FULL_WIDTH)
          .borderRadius(CommonConstants.FILLET)
          .height(this.breakPoint === CommonConstants.BREAK_POINT_LG ? CommonConstants.BANNER_HEIGHT_LG :
          CommonConstants.BANNER_HEIGHT_NORMAL)
        this.groupBuilder()
        Column({ space: CommonConstants.PADDING }) {
          LazyForEach(this.squareList, (item: FriendCircleObj) => {
            TopicListItemComp({
              itemData: item,
              isTime: false,
              isCircle: false
            })
          })
        }
      }
      .padding(CommonConstants.PADDING)
    }
    .height(CommonConstants.FULL_HEIGHT)
    .scrollBar(BarState.Off)
  }
}


