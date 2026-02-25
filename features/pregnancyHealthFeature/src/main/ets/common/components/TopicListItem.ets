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
import { TopicLabelComp } from './TopicLabelComp';

@Component
export struct TopicListItemComp {
  @Prop itemData: FriendCircleObj;
  @Prop isTime: boolean;
  @Prop isCircle: boolean;
  @Consume('pageInfos') pageInfos: NavPathStack;

  build() {
    Column() {
      Column({ space: CommonConstants.PADDING }) {
        Row({ space: CommonConstants.PADDING / 2 }) {
          Image(this.itemData.headPortrait)
            .width(CommonConstants.ICON_SIZE_24)
            .height(CommonConstants.ICON_SIZE_24)
          Column() {
            Text(this.itemData.userName)
              .fontSize(CommonConstants.FONT_SIZE_12)
            if (this.isTime) {
              Text(this.itemData.time)
                .fontSize(CommonConstants.FONT_SIZE_12)
                .fontColor(CommonConstants.MAIN_COLOR)
            }
          }
          .alignItems(HorizontalAlign.Start)

          Blank()

          Text('+ 关注')
            .fontSize(CommonConstants.FONT_SIZE_12)
            .width(50)
            .height(24)
            .borderRadius(12)
            .backgroundColor(CommonConstants.MAIN_COLOR_LIGHT)
            .fontColor(CommonConstants.WHITE_COLOR)
            .textAlign(TextAlign.Center)
        }
        .width(CommonConstants.FULL_WIDTH)

        Text(this.itemData.contentText)
          .fontSize(CommonConstants.FONT_SIZE_14)
          .maxLines(3)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Image(this.itemData.img)
          .height(CommonConstants.WECHAT_IMAGE_HEIGHT)
        Row(){
          if(!this.isCircle){
            TopicLabelComp({ text: this.itemData.group })
          } else if (this.isCircle && this.itemData.topic){
            TopicLabelComp({ text: `# ${this.itemData.topic}` })
          }
        }
      }
      .alignItems(HorizontalAlign.Start)
      .padding(CommonConstants.PADDING)

      Divider().color(CommonConstants.MAIN_COLOR)
      Flex() {
        Row({ space: CommonConstants.PADDING / 3 }) {
          Image(this.itemData.isCollection ? $r('app.media.family_star') : $r('app.media.kid_star1'))
            .width(CommonConstants.ICON_SIZE_18)
            .fillColor(this.itemData.isCollection ? CommonConstants.MAIN_COLOR : CommonConstants.MAIN_COLOR_LIGHT)
          Text(`${this.itemData.collectNum || 0}`).textStyle()
        }
        .flexGrow(1)
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.itemData.isCollection = !this.itemData.isCollection;
        })

        Row({ space: CommonConstants.PADDING / 3 }) {
          Image($r('app.media.mode_comment')).width(CommonConstants.ICON_SIZE_18)
            .fillColor(CommonConstants.MAIN_COLOR)
          Text(`${this.itemData.commentNum}`).textStyle()
        }.flexGrow(1).justifyContent(FlexAlign.Center)

        Row({ space: CommonConstants.PADDING / 3 }) {
          Image(this.itemData.isCollect ? $r('app.media.heart_check') : $r("app.media.favorite"))
            .width(CommonConstants.ICON_SIZE_18)
            .fillColor(this.itemData.isCollect ? CommonConstants.MAIN_COLOR : CommonConstants.MAIN_COLOR_LIGHT)
          Text(`${this.itemData.collectNUm}`).textStyle()
        }.flexGrow(1).justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.itemData.isCollect = !this.itemData.isCollect;
        })
      }
      .padding({
        top: CommonConstants.PADDING,
        bottom: CommonConstants.PADDING
      })
      .width(CommonConstants.FULL_WIDTH)
    }
    .alignItems(HorizontalAlign.Start)
    .width(CommonConstants.FULL_WIDTH)
    .backgroundColor(CommonConstants.WHITE_COLOR)
    .borderRadius(CommonConstants.FILLET)
    .onClick(() => {
      this.pageInfos.pushPathByName('detail', this.itemData);
    })
  }
}

@Extend(Text)
function textStyle() {
  .fontSize(CommonConstants.FONT_SIZE_12)
  .fontColor(CommonConstants.MAIN_COLOR)
}

