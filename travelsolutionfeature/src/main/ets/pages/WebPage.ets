/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import { WebViewComponent } from '../common/components/CommonWeb';


interface IWebPage {
  pageTitle: string;
  pageUrl: string;
}

@Entry
@Component
struct WebPage {
  @State params: object = this.getUIContext().getRouter().getParams();

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Row() {
        Column() {
          Row() {
            Image($r('app.media.ic_back'))
              .width('30vp')
              .height('30vp')
              .margin({ left: '7.2%' })
              .onClick(() => {
                this.getUIContext().getRouter().back();
              })
            Text((this.params as IWebPage).pageTitle)
              .fontSize('20vp')
              .width('82.2%')
              .height('50%')
              .fontColor('#000000')
              .margin({ left: '5%' })
          }.height('7.2%')

          WebViewComponent({ pageUrl: (this.params as IWebPage).pageUrl })
        }.width('100%')
        .height('100%')
      }

    }
  }
}
