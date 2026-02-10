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
export struct ChangePsd {
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    NavDestination() {
      Column() {
        Text('更改登录密码')
          .height('100vp')
          .fontSize(25)

        Row() {
          Text('旧密码')
            .width('20%')
            .fontColor(Color.Red)
            .height('50vp')

          TextArea({ placeholder: '请输入旧密码' })
            .fontSize(20)
            .height('50vp')
            .backgroundColor(Color.Transparent)
        }

        Row() {
          Text('密码')
            .width('20%')
            .fontColor(Color.Red)
            .height('50vp')

          TextArea({ placeholder: '8-16位字母数字组合' })
            .fontSize(20)
            .height('50vp')
            .backgroundColor(Color.Transparent)
        }

        Row() {
          Text('确认密码')
            .width('20%')
            .fontColor(Color.Red)
            .height('50vp')

          TextArea({ placeholder: '请确认新密码' })
            .fontSize(20)
            .height('50vp')
            .backgroundColor(Color.Transparent)
        }

      }
      .padding('12vp')


      Button('确定')
        .width('60%')
        .backgroundColor(Color.Blue)
        .fontColor(Color.White)
    }.padding({ top: this.topRectHeight })
  }
}
