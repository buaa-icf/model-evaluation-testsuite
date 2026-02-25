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
  CommonConstants,
  SearchInputComp,
  FriendCircleObj,
  FriendCircleList,
  LazyDataSource,
  ToggleComp,
  TopicListItemComp,
  dropPositingPage
} from '../../common/Index';
import { Constants } from '../constants/Constants';

@Component
export struct RecommendPage {
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @State friendCircleList: LazyDataSource<FriendCircleObj> = new LazyDataSource();
  @Consume('pageInfos') pageInfos: NavPathStack;
  uiContext: UIContext = this.getUIContext();
  context: Context = this.uiContext.getHostContext() as Context;

  aboutToAppear(): void {
    this.friendCircleList.pushArrayData(FriendCircleList);
  }

  build() {
    Column() {
      Row({ space: CommonConstants.PADDING }) {
        Image($r('app.media.mail'))
          .height(CommonConstants.ICON_SIZE_24)
          .fillColor(CommonConstants.MAIN_COLOR)
          .onClick(() => {
            this.pageInfos.pushPath({ name: 'messagePage' })
          })
        SearchInputComp({ placeholderText: '胎动' })
        Column() {
          Image($r('app.media.edit'))
            .height(CommonConstants.ICON_SIZE_18)
            .fillColor(CommonConstants.MAIN_COLOR)
          Text('发帖')
            .fontSize(CommonConstants.FONT_SIZE_12)
            .fontColor(CommonConstants.MAIN_COLOR)
        }
        .onClick(() => {
          dropPositingPage(this.context, this.pageInfos);
        })
      }
      .justifyContent(FlexAlign.End)
      .width(CommonConstants.FULL_WIDTH)
      .padding({ bottom: CommonConstants.PADDING / 3 })

      Scroll() {
        Column({ space: CommonConstants.PADDING }) {
          Row() {
            Column() {
              Text('记录经期后，可更新预测')
                .fontWeight(FontWeight.Bold)
                .fontColor(CommonConstants.WHITE_COLOR)
              Blank()
              Text('查看详情')
                .fontSize(CommonConstants.FONT_SIZE_14)
                .padding({ left: CommonConstants.PADDING, right: CommonConstants.PADDING })
                .height(Constants.DETAIL_HEIGHT)
                .borderRadius(Constants.DETAIL_HEIGHT / 2)
                .backgroundColor(Constants.DETAIL_BACKGROUND_COLOR)
                .border({ width: 0.5, color: CommonConstants.WHITE_COLOR })
                .fontColor(CommonConstants.MAIN_COLOR)
            }
            .height(CommonConstants.FULL_HEIGHT)
            .alignItems(HorizontalAlign.Start)
          }
          .padding({
            left: CommonConstants.PADDING * 2,
            right: CommonConstants.PADDING * 2,
            top: CommonConstants.PADDING * 3,
            bottom: CommonConstants.PADDING * 3
          })
          .width(CommonConstants.FULL_WIDTH)
          .backgroundColor(CommonConstants.MAIN_COLOR)
          .height(Constants.BOX_HEIGHT)
          .borderRadius(CommonConstants.FILLET)

          Row({ space: CommonConstants.PADDING / 2 }) {
            Image($r('app.media.water_drop'))
              .height(CommonConstants.ICON_SIZE_24)
              .fillColor(CommonConstants.MAIN_COLOR)
            Text('大姨妈来了')
            Blank()
            ToggleComp()
          }.width(CommonConstants.FULL_WIDTH)
          .padding(CommonConstants.PADDING / 2)
          .backgroundColor(CommonConstants.WHITE_COLOR)
          .borderRadius(CommonConstants.FILLET)

          Column({ space: CommonConstants.PADDING }) {
            LazyForEach(this.friendCircleList, (item: FriendCircleObj) => {
              Row() {
                TopicListItemComp({
                  itemData: item,
                  isTime: false,
                  isCircle: true
                })
              }
              .backgroundColor(CommonConstants.WHITE_COLOR)
              .borderRadius(CommonConstants.FILLET)
            })
          }
        }
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
      .padding({ top: CommonConstants.PADDING, bottom: CommonConstants.PADDING })
    }
    .width(CommonConstants.FULL_WIDTH)
    .height(CommonConstants.FULL_HEIGHT)
    .padding({
      top: this.statusBarHeight + CommonConstants.PADDING,
      left: CommonConstants.PADDING,
      right: CommonConstants.PADDING,
    })
  }
}

@Extend(Text)
function textStyle() {
  .fontSize(CommonConstants.FONT_SIZE_12)
  .fontColor(CommonConstants.MAIN_COLOR)
}

@Component
struct FriendCircleListItem {
  @Prop itemData: FriendCircleObj;

  build() {
    Column({ space: CommonConstants.PADDING }) {
      if (this.itemData.topic) {
        Text(`# ${this.itemData.topic}`)
          .textStyle()
          .height(Constants.TOPIC_HEIGHT)
          .backgroundColor('#ffece8e8')
          .borderRadius(Constants.TOPIC_HEIGHT / 2)
          .padding({ left: CommonConstants.PADDING / 2, right: CommonConstants.PADDING / 2 })
      }
      Text(this.itemData.contentText)
        .fontSize(CommonConstants.FONT_SIZE_14)
        .maxLines(3)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
      Image(this.itemData.img)
        .height(CommonConstants.WECHAT_IMAGE_HEIGHT)
        .fillColor(CommonConstants.MAIN_COLOR)
      Row({ space: CommonConstants.PADDING }) {
        Row({ space: CommonConstants.PADDING / 3 }) {
          Image(this.itemData.headPortrait)
            .width(Constants.HEAD_PORTRAIT_SIZE)
            .height(Constants.HEAD_PORTRAIT_SIZE)
          Text(this.itemData.userName).textStyle()
        }

        Blank()
        Row({ space: CommonConstants.PADDING / 3 }) {
          Image($r('app.media.mode_comment')).width(CommonConstants.ICON_SIZE_18)
            .fillColor(CommonConstants.MAIN_COLOR)
          Text(`${this.itemData.commentNum}`).textStyle()
        }

        Row({ space: CommonConstants.PADDING / 3 }) {
          Image(this.itemData.isCollect ? $r("app.media.heart_check") : $r("app.media.favorite"))
            .width(CommonConstants.ICON_SIZE_18)
            .fillColor(CommonConstants.MAIN_COLOR)
            .onClick(() => {
              this.itemData.isCollect = !this.itemData.isCollect;
            })
          Text(`${this.itemData.collectNUm}`).textStyle()
        }
      }
      .width(CommonConstants.FULL_WIDTH)
    }
    .alignItems(HorizontalAlign.Start)
  }
}

