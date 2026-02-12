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


@Component
export struct Notice {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  dayjs(): string {
    let date = new Date();
    let time: string = `${date.getFullYear()}-${(date.getMonth() + 1).toString().padStart(2, '0')}-${date.getDate().toString().padStart(2, '0')} ${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')}:${date.getSeconds().toString().padStart(2, '0')}`;
    return time;
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Text('地铁运营公告').fontSize(25).textAlign(TextAlign.Center).width('100%')
        }
        // 设置顶部绘制延伸到状态栏
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])

        Text(this.dayjs())

        TextArea({ text: $r('app.string.notice') })
          .backgroundColor(Color.Orange)
      }
    }.padding({ top: this.topRectHeight })
  }
}