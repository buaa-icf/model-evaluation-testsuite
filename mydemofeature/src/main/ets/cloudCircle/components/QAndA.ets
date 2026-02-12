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

import { CommonConstants, LazyDataSource, BreakPointUtil } from '../../common/Index';
import { QAndAData, QAndAList } from '../model/QAndAModel';

@Component
export struct QAndAComp {
  @State qAndAList: LazyDataSource<QAndAData> = new LazyDataSource();
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;

  aboutToAppear(): void {
    this.qAndAList.pushArrayData([...QAndAList, ...QAndAList])
  }

  build() {
    WaterFlow() {
      LazyForEach(this.qAndAList, (item: QAndAData) => {
        FlowItem() {
          Column({ space: CommonConstants.PADDING / 2 }) {
            Text(item.questionTitle)
              .fontWeight(CommonConstants.FONT_WEIGHT_SEVEN)

            Text() {
              Span('专家审核：')
                .fontSize(CommonConstants.FONT_SIZE_12)
                .fontColor('#ffff7400')
                .padding({ left: CommonConstants.PADDING / 3, right: CommonConstants.PADDING / 3 })
              Span(item.answerStr)
                .fontSize(CommonConstants.FONT_SIZE_12)
                .fontColor(CommonConstants.MAIN_COLOR)
            }
            .lineHeight(CommonConstants.FONT_SIZE_16)
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

            Row() {
              Image(item.doctorHeadPortrait)
                .width(CommonConstants.ICON_SIZE_14)
                .height(CommonConstants.ICON_SIZE_14)
                .margin({ right: CommonConstants.PADDING / 2 })
              Text(`${item.doctorFirstName}医生`)
                .fontSize(CommonConstants.FONT_SIZE_12)
                .fontColor(CommonConstants.MAIN_COLOR)
                .margin({ right: CommonConstants.PADDING / 2 })

              Blank()
              Text(`${item.answerNum}回答`).textStyle()
                .margin({ right: CommonConstants.PADDING })
              Text(`${item.readNum}阅读`).textStyle()
            }
            .width(CommonConstants.FULL_WIDTH)
          }
          .alignItems(HorizontalAlign.Start)
        }
        .backgroundColor(CommonConstants.WHITE_COLOR)
        .borderRadius(CommonConstants.FILLET)
        .padding(CommonConstants.PADDING)
        .width(CommonConstants.FULL_WIDTH)
      })
    }
    .columnsTemplate(BreakPointUtil.getInstance().getColumnsTemplate2(this.breakPoint))
    .columnsGap(CommonConstants.PADDING)
    .rowsGap(CommonConstants.PADDING)
    .padding(CommonConstants.PADDING)
  }
}

@Extend(Text)
function textStyle() {
  .fontSize(CommonConstants.FONT_SIZE_12)
  .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
}

