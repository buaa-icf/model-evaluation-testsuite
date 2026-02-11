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
export struct ChangePhone {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column() {
        Text('更换绑定手机号')
          .height('100vp')
          .fontSize(25)

        Row() {
          Text('+86')
            .width('15%')
            .fontColor(Color.Red)
            .height('50vp')

          TextArea({ placeholder: '手机号' })
            .fontSize(20)
            .height('50vp')
            .backgroundColor(Color.Transparent)
        }
        .width('100%')

        Row() {
          Text('验证码')
            .width('15%')
            .fontColor(Color.Red)
            .height('50vp')

          TextArea({ placeholder: '手机号' })
            .fontSize(20)
            .height('50vp')
            .backgroundColor(Color.Transparent)
            .width('50%')

          Button('发送验证码')
            .backgroundColor(Color.Blue)
            .fontColor(Color.White)
        }
        .width('100%')
      }
      .padding('12vp')
      .width('100%')


      Button('确定')
        .width('60%')
        .backgroundColor(Color.Blue)
        .fontColor(Color.White)
    }
    .padding({ top: this.topRectHeight })
  }
}
