/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { EmailSendNavHeader } from '../components/EmailSendNavHeader';

interface IItem {
  title: string;
  placeholder: string;
  value?: string;
  image: string;
}

@Component
export struct EmailPage {
  @State content: string = '';
  @State itemList: IItem[] = [
    {
      title: '收件人:',
      placeholder: '',
      value: '',
      image: 'app.media.add_blue'
    },
    {
      title: '抄送:',
      placeholder: '',
      value: '',
      image: 'app.media.add_blue'
    },
    {
      title: '主题:',
      placeholder: '',
      value: '',
      image: 'app.media.extra'
    }];
  @State Radio1: string = '';
  @State Radio1Check: boolean = false;

  @Builder
  oneLine(item: IItem) {
    Row() {
      Text(item.title).width(55);
      TextInput({ text: item.value, placeholder: item.placeholder })
        .layoutWeight(1).margin({ left: 5, right: 10 })
        .backgroundColor(Color.White);
      Image($r(item.image)).width(20).aspectRatio(1);
    }
    .width('100%')
    .backgroundColor(Color.White)
    .padding({
      left: 10,
      right: 10,
      top: 5,
      bottom: 5
    });

    Divider();
  }

  build() {
    Stack() {
      NavDestination() {
        Column() {
          EmailSendNavHeader();
          ForEach(this.itemList, (item: IItem) => {
            this.oneLine(item);
          });

          TextArea({ placeholder: '输入正文' })
            .placeholderFont({ size: '16fp' })
            .fontColor($r('sys.color.font_primary'))
            .placeholderColor(Color.Gray)
            .height('140vp')
            .fontSize('16fp')
            .margin({ top: '8vp' })
            .backgroundColor(Color.White)
            .borderRadius(0)
            .onChange((value: string) => {
              this.content = value;
            });
        }
        .height('100%');
      }
      .hideTitleBar(true)
      .height('100%')
      .backgroundColor('#EDEFF3');
    };
  }
}