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

import { ActivityData, ActivityList } from '../model/ActivityModel';
import { CommonConstants, LazyDataSource } from '../../common/Index';

@Component
export struct ActivityComp {
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;
  activityList: LazyDataSource<ActivityData> = new LazyDataSource();

  aboutToAppear() {
    this.activityList.pushArrayData(ActivityList);
  }

  build() {
    List() {
      LazyForEach(this.activityList, (item: ActivityData) => {
        ListItem() {
          Column(){
            Image(item.bannerIamge)
              .width(CommonConstants.FULL_WIDTH)
              .height(this.breakPoint === CommonConstants.BREAK_POINT_LG ? CommonConstants.BANNER_HEIGHT_LG :
              CommonConstants.BANNER_HEIGHT_NORMAL)
            Column({ space: CommonConstants.PADDING / 2 }){
              Text(item.title)
                .fontSize(CommonConstants.FONT_SIZE_16)
                .fontWeight(CommonConstants.FONT_WEIGHT_FIVE)
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
              Row({ space: CommonConstants.PADDING / 2 }){
                Text('参与领好奖').fontSize(CommonConstants.FONT_SIZE_12)
                  .fontColor(CommonConstants.WHITE_COLOR)
                  .backgroundColor(CommonConstants.MAIN_COLOR)
                  .padding({ left: CommonConstants.PADDING / 3, right: CommonConstants.PADDING / 3 })
                  .borderRadius(CommonConstants.FILLET / 2)
                  .height(CommonConstants.FONT_SIZE_18)
                Text(item.prize)
                  .fontSize(CommonConstants.FONT_SIZE_12)
                  .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
                  .layoutWeight(1)
              }
              Row(){
                Text(){
                  Span(`活动倒计时：`)
                    .fontSize(CommonConstants.FONT_SIZE_12)
                  Span(`${item.endDay}`)
                    .fontSize(CommonConstants.FONT_SIZE_16)
                    .fontWeight(CommonConstants.FONT_WEIGHT_FIVE)
                  Span(' 天').fontSize(CommonConstants.FONT_SIZE_12)
                }
                  .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
                Blank()
                Text('即刻参与')
                  .fontSize(CommonConstants.FONT_SIZE_12)
                  .fontColor(CommonConstants.WHITE_COLOR)
                  .backgroundColor(CommonConstants.MAIN_COLOR)
                  .padding({ left: CommonConstants.PADDING / 2, right: CommonConstants.PADDING / 2 })
                  .borderRadius(CommonConstants.FONT_SIZE_24 / 2)
                  .height(CommonConstants.FONT_SIZE_24)
              }
              .width(CommonConstants.FULL_WIDTH)
            }
            .alignItems(HorizontalAlign.Start)
            .padding(CommonConstants.PADDING)
          }
          .alignItems(HorizontalAlign.Start)
        }
        .margin(CommonConstants.PADDING / 2)
        .backgroundColor(CommonConstants.WHITE_COLOR)
        .borderRadius(CommonConstants.FILLET)
        .clip(true)
      })
    }
    .scrollBar(BarState.Off)
    .lanes(this.breakPoint === CommonConstants.BREAK_POINT_LG ? 2 : 1)
    .padding(CommonConstants.PADDING / 2)
    .height(CommonConstants.FULL_HEIGHT)
    .width(CommonConstants.FULL_WIDTH)
  }
}

