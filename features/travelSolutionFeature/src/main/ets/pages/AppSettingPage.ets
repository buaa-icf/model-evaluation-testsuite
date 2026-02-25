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

import { QuitLoginDialog } from '../personal/viewmodel/QuitLoginDialog';

@Builder
export function GlobalTitle(tex: string, pageStack: NavPathStack) {
  Column() {
    Flex({ direction: FlexDirection.Row }) {
      Image($r('app.media.ic_back'))
        .height('10%')
        .aspectRatio(1)
        .width('10%')
        .onClick(() => {
          pageStack.pop();
        })

      Flex({ justifyContent: FlexAlign.Center }) {
        Text(tex)
          .fontSize(25)
      }

      Image($r('app.media.icon_more_dark_theme'))
        .height('10%')
        .aspectRatio(1)
        .width('10%')
    }
    .height('30vp')
    .width('100%')
    .margin({ bottom: '18vp' })
  }
  .width('100%')
  .padding({ top: '12vp', bottom: '12vp', left: '8' })
}

export class ItemData {
  title: string;
  img: Resource;
  others?: string;

  constructor(title: string, img: Resource, others?: string) {
    this.title = title;
    this.img = img;
    this.others = others;
  }
}

export class MainViewModel {
  getSettingListData(): Array<ItemData> {
    let settingListData: ItemData[] = [
      new ItemData('修改手机号', $r('app.media.subway'), 'ChangePhone'),
      new ItemData('修改密码', $r('app.media.subway'), 'ChangePsd'),
      new ItemData('个人信息', $r('app.media.subway'), 'PersonCenter'),
      new ItemData('隐私数据清单', $r('app.media.subway'), 'PrivacyDataInventory'),
      new ItemData('第三方应用共享清单', $r('app.media.subway'), 'ThirdPartSharing'),
      new ItemData('隐私政策', $r('app.media.subway'), 'PrivacyPolicy'),
      new ItemData('用户协议', $r('app.media.subway'), 'UserAgreements'),
      new ItemData('关于', $r('app.media.subway'), 'AboutApp'),
    ];
    return settingListData;
  }
}

@Entry
@Component
export struct AppSettingPage {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  mainViewModel: MainViewModel = new MainViewModel();
  dialog: CustomDialogController = new CustomDialogController({
    builder: QuitLoginDialog({
      cancel: () => {
        this.onCancel()
      },
      confirm: () => {
        this.onConfirm()
      },
    }),
    cancel: this.onCancel,
    autoCancel: true,
    gridCount: 4,
    customStyle: false
  });

  onCancel() {
    this.dialog?.close();
  }

  onConfirm() {
    AppStorage.set<string>('userAccount', '');
    this.pageStack.pushPathByName('LoginPage', null);
  }

  @Builder
  settingCell(item: ItemData) {
    Row() {
      Row({ space: 12 }) {
        Image(item.img)
          .width(22)
          .height(22)
        Text(item.title)
          .fontSize(16)
      }

      Image($r('app.media.novel_page_ad_arrow'))
        .width(12)
        .height(24)
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width('100%')
    .padding({
      left: 8,
      right: 22
    })
    .onClick(() => {
      this.pageStack.pushPathByName(item.others, null);
    })
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column }) {
        GlobalTitle('设置', this.pageStack)
        Scroll() {
          Column({ space: 12 }) {

            List() {
              ForEach(this.mainViewModel.getSettingListData(), (item: ItemData) => {
                ListItem() {
                  this.settingCell(item)
                }
                .height(48)
              }, (item: ItemData) => JSON.stringify(item))
            }
            .scrollBar(BarState.Off)
            .backgroundColor(Color.White)
            .width('100%')
            .height('60%')
            .divider({
              strokeWidth: 0.25,
              color: Color.Grey,
              startMargin: 42,
              endMargin: 24
            })
            .borderRadius(16)
            .padding({ top: 4, bottom: 4 })

            Blank()

            Button('退出登录', { type: ButtonType.Capsule })
              .width('90%')
              .height(40)
              .fontSize(20)
              .backgroundColor('#ffffff')
              .fontWeight(FontWeight.Medium)
              .backgroundColor('#ff20a3fa')
              .margin({ bottom: 55 })
              .onClick(() => {
                this.dialog.open();
              })

          }.height('100%')

        }
      }.height('100%')
      .padding({ top: this.topRectHeight })
    }
    .hideTitleBar(true)
  }
}














