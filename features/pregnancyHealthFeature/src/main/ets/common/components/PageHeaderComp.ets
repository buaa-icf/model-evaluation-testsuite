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

@Component
export struct PageHeaderComp {
  @Prop title: ResourceStr;
  backAction: Function = ()=>{
    console.info('返回操作')
  }

  build() {
    Stack(){
      Text(this.title)
        .fontSize(CommonConstants.FONT_SIZE_16)
        .fontWeight(FontWeight.Bold)
      Stack({ alignContent: Alignment.Start }){
        Image($r('app.media.arrow_back'))
          .width(CommonConstants.ICON_SIZE_18)
          .fillColor(CommonConstants.MAIN_COLOR)
          .onClick(()=>{
            this.backAction()
          })
      }.width(CommonConstants.FULL_WIDTH)
    }.width(CommonConstants.FULL_WIDTH)
    .padding(CommonConstants.PADDING)
  }
}
