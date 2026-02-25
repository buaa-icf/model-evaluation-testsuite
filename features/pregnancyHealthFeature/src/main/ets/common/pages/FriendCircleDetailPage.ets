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

import { CommonConstants } from '../constants/CommonConstants';
import { FriendCircleObj } from '../model/FriendCircleModel';
import { Logger } from '../utils/LoggerUtil';
import { JSON } from '@kit.ArkTS';
import { CommentData, CommentList, MoreCommentList } from '../model/CommentModel';
import { LazyDataSource } from '../model/LazyDataSource';
import { TopicLabelComp } from '../components/TopicLabelComp';
import { PageHeaderComp } from '../components/PageHeaderComp';

@Component
export struct FriendCircleDetailPage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  detailData: FriendCircleObj | undefined = undefined;
  commentList: LazyDataSource<CommentData> = new LazyDataSource();

  aboutToAppear() {
    this.commentList.pushArrayData(CommentList);
  }

  build() {
    NavDestination() {
      PageHeaderComp({
        title: '详情',
        backAction: () => {
          this.pageInfos.pop()
        }
      })
      Scroll() {
        Column() {
          Column({ space: CommonConstants.PADDING }) {
            Row() {
              Image(this.detailData?.headPortrait)
                .width(40)
                .height(40)
              Column({ space: CommonConstants.PADDING / 2 }) {
                Text(this.detailData?.userName)
                  .fontSize(CommonConstants.FONT_SIZE_14)
                  .fontWeight(CommonConstants.FONT_WEIGHT_FIVE)
                  .fontColor(CommonConstants.MAIN_COLOR)
                Text(this.detailData?.time)
                  .fontSize(CommonConstants.FONT_SIZE_12)
                  .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
              }
              .alignItems(HorizontalAlign.Start)
              .width(CommonConstants.FULL_WIDTH)
              .margin({ left: CommonConstants.PADDING })
            }

            Text(this.detailData?.contentText)
              .fontSize(CommonConstants.FONT_SIZE_14)
            Image(this.detailData?.img)
              .width(CommonConstants.FULL_WIDTH)
            Row({ space: CommonConstants.PADDING }) {
              if (this.detailData?.topic) {
                TopicLabelComp({ text: `# ${this.detailData?.topic}` })
              }
              TopicLabelComp({ text: this.detailData?.group })
            }.width(CommonConstants.FULL_WIDTH)
          }
          .padding(CommonConstants.PADDING)
          .backgroundColor(CommonConstants.WHITE_COLOR)
          .margin({ bottom: CommonConstants.PADDING })
          .alignItems(HorizontalAlign.Start)

          Column({ space: CommonConstants.PADDING }) {
            Text('评论 1500 条')
            LazyForEach(this.commentList, (item: CommentData) => {
              this.Comment(item);
            }, (item: CommentData, index?: number) => JSON.stringify(item) + index)
            Column() {
              Text('更多评论')
                .fontSize(CommonConstants.FONT_SIZE_12)
                .width(120)
                .height(30)
                .textAlign(TextAlign.Center)
                .border({
                  width: 1,
                  color: '#33000000',
                  radius: 15
                })
                .onClick(() => {
                  if (this.commentList !== undefined) {
                    this.commentList.addData(this.commentList.totalCount(), MoreCommentList);
                  }
                })
            }.width(CommonConstants.FULL_WIDTH)
          }
          .alignItems(HorizontalAlign.Start)
          .padding(CommonConstants.PADDING)
          .backgroundColor(CommonConstants.WHITE_COLOR)
        }
        .padding({ bottom: CommonConstants.PADDING })

      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
    }
    .padding({ top: this.statusBarHeight })
    .hideTitleBar(true)
    .backgroundColor(CommonConstants.MAIN_BACKGROUND_COLOR)
    .onReady((event: NavDestinationContext) => {
      this.detailData = event.pathInfo.param as FriendCircleObj;
      Logger.info(`${JSON.stringify(this.detailData)}`)
    })
  }

  @Builder
  Comment(item: CommentData) {
    Column({ space: CommonConstants.PADDING }) {
      Row() {
        Image(item.headPortrait)
          .objectFit(ImageFit.Contain)
          .width(30)
          .height(30)
        Column({ space: CommonConstants.PADDING / 2 }) {
          Text(item.userName)
            .fontSize(CommonConstants.FONT_SIZE_14)
            .fontWeight(CommonConstants.FONT_WEIGHT_FIVE)
            .fontColor(CommonConstants.MAIN_COLOR)
          Text(item.commentDate)
            .fontSize(CommonConstants.FONT_SIZE_12)
            .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
        }
        .alignItems(HorizontalAlign.Start)
        .width(CommonConstants.FULL_WIDTH)
        .margin({ left: CommonConstants.PADDING })
      }
      .width(CommonConstants.FULL_WIDTH)

      Text(item.commentStr)
        .fontSize(CommonConstants.FONT_SIZE_14)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .alignItems(HorizontalAlign.Start)
  }
}


