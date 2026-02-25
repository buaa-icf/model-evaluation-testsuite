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

import { StyleConstants } from '../../common/constants/StyleConstants';
import { MoreFunction } from '../viewmodel/IconButtonModel';
import { QuitLoginDialog } from '../viewmodel/QuitLoginDialog';
import { MORE_FUNC_ITEMS } from '../viewmodel/PersonalData';

@Component
export struct Personal {
  @StorageProp('userAccount') userAccount: string = '';
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  dialog: CustomDialogController = new CustomDialogController({
    builder: QuitLoginDialog({
      cancel: this.onCancel,
      confirm: this.onConfirm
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
    this.getUIContext().getRouter().pushUrl({
      url: 'pages/MainPage'
    });
  }

  @Styles
  cardStyle(){
    .width(StyleConstants.FULL_WIDTH)
    .backgroundColor(Color.White)
    .borderRadius($r('app.float.vp_sixteen'))
    .margin('6vp')
  }

  @Builder
  Avatar() {
    Column() {
      Row() {
        Image($r('app.media.ic_person'))
          .width($r('app.float.icon_person_size'))
          .height($r('app.float.icon_person_size'))
          .borderRadius($r('app.float.vp_twenty_four'))
        Column() {
          Text(this.userAccount || '登录/注册')
            .fontSize($r('app.float.vp_eighteen'))
            .fontWeight(600)
            .fontColor('#e6000000')
            .margin({ bottom: $r('app.float.vp_four') })
            .textAlign(TextAlign.Start)
            .onClick(() => {
              if (!this.userAccount) {
                this.pageStack.pushPathByName('LoginPage', null);
              }
            })
        }
        .justifyContent(FlexAlign.Center)
        .margin({ left: $r('app.float.vp_eight') })
      }
      .height($r('app.float.icon_person_size'))
      .width(StyleConstants.FULL_WIDTH)

      Row() {
        this.AccountPoints('0', '积分')
        Divider()
          .vertical(true)
          .color($r('app.color.sixty_alpha_white'))
          .height($r('app.float.vp_sixteen'))
        this.AccountPoints('0', '优惠券')
        Divider()
          .vertical(true)
          .color($r('app.color.sixty_alpha_white'))
          .height($r('app.float.vp_sixteen'))
        this.AccountPoints('0', '代金券')
      }
      .justifyContent(FlexAlign.SpaceAround)
      .width(StyleConstants.FULL_WIDTH)
      .margin({
        top: $r('app.float.vp_sixteen'),
      })
    }
    .width(StyleConstants.FULL_WIDTH)
    .backgroundColor(Color.White)
    .borderRadius(16)
    .padding(12)
  }

  @Builder
  AccountPoints(pointValue: Resource | string, pointName: Resource | string) {
    Column() {
      Text(pointValue)
        .fontWeight(500)
        .fontSize($r('app.float.vp_twenty'))
        .fontColor('#e6000000')
        .margin({ bottom: $r('app.float.vp_four') })
      Text(pointName)
        .fontSize($r('app.float.vp_fourteen'))
        .fontColor('#99000000')
    }
  }

  @Builder
  CommonFunctions() {
    Column() {
      Flex({
        justifyContent: FlexAlign.SpaceBetween,
        alignItems: ItemAlign.Center
      }) {
        Text('常用功能')
          .fontColor('#e6000000')
          .fontSize('18vp')
          .fontWeight(FontWeight.Bold)
      }
      .padding({ bottom: $r('app.float.vp_eight') })

      Flex({
        justifyContent: FlexAlign.SpaceAround,
        alignItems: ItemAlign.Center,
        direction: FlexDirection.Row
      }) {
        Column({ space: 8 }) {
          Image($r('app.media.ic_travel')).width(24).height(24)
          Text('乘车记录')
            .fontSize($r('app.float.small_font_size'))
            .fontColor('#99000000')
        }
        .onClick(() => {
          this.pageStack.pushPathByName('TravelRecord', null);
        })

        Column({ space: 8 }) {
          Image($r('app.media.ic_card')).width(24).height(24)
          Text('我的卡包')
            .fontSize($r('app.float.small_font_size'))
            .fontColor('#99000000')
        }
        .onClick(() => {
          this.pageStack.pushPathByName('MyCardCase', null);
        })

        Column({ space: 8 }) {
          Image($r('app.media.ic_pay')).width(24).height(24)
          Text('交易明细')
            .fontSize($r('app.float.small_font_size'))
            .fontColor('#99000000')
        }
        .onClick(() => {
          this.pageStack.pushPathByName('TransactionRecord', null);
        })
      }
      .width(StyleConstants.FULL_WIDTH)
      .backgroundColor(Color.White)
      .borderRadius($r('app.float.vp_sixteen'))
      .padding({ top: $r('app.float.vp_twelve'), bottom: $r('app.float.vp_twelve') })
    }
    .width(StyleConstants.FULL_WIDTH)
    .borderRadius($r('app.float.vp_sixteen'))
    .margin({ top: $r('app.float.vp_twenty_four') })
  }

  @Builder
  MoreFunction() {
    Column() {
      Text('更多功能')
        .fontColor('#e6000000')
        .fontSize($r('app.float.big_font_size'))
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: $r('app.float.vp_eight') })
      List({ initialIndex: 0 }) {
        ForEach(MORE_FUNC_ITEMS, (func: MoreFunction) => {
          ListItem() {
            Row() {
              Image(func.icon)
                .width(20)
                .aspectRatio(1)
                .margin({ right: $r('app.float.vp_eight') })
              Text(func.title)
                .fontSize($r('app.float.middle_font_size'))
                .lineHeight($r('app.float.vp_twenty'))
                .fontColor('#e6000000')

              Blank()

              Image($r('app.media.ic_right_ad_arrow'))
                .width(16)
                .aspectRatio(1)
            }.width('100%')
            .padding({
              left: $r('app.float.vp_sixteen'),
              right: $r('app.float.vp_sixteen'),
              top: $r('app.float.vp_twelve'),
              bottom: $r('app.float.vp_twelve')
            })
          }
        }, (func: MoreFunction) => func.title)
      }.width('100%')
      .borderRadius($r('app.float.vp_sixteen'))
      .backgroundColor(Color.White)
      .divider({
        strokeWidth: 1,
        color: '#0d000000',
        startMargin: $r('app.float.vp_sixteen'),
        endMargin: $r('app.float.vp_sixteen')
      })
    }
    .alignItems(HorizontalAlign.Start)
    .width(StyleConstants.FULL_WIDTH)
    .margin({ top: $r('app.float.vp_twenty_four') })
  }

  build() {
    Stack({ alignContent: Alignment.Top }) {
      Column().width('100%').height('100%')
        .linearGradient({
          direction: GradientDirection.Bottom,
          colors: [['#0a59f7', 0], ['#0a59f7', 0.13], ['#f1f3f5', 0.34], ['#f1f3f5', 1]]
        })
      Flex({ direction: FlexDirection.Column }) {
        Row() {
          Image($r('app.media.ic_setting'))
            .width($r('app.float.vp_twenty'))
            .height($r('app.float.vp_twenty'))
            .onClick(() => {
              this.pageStack.pushPathByName('AppSettingPage', null);
            })

          Image($r('app.media.ic_scan'))
            .width($r('app.float.vp_twenty'))
            .height($r('app.float.vp_twenty'))
            .margin({ left: $r('app.float.vp_twelve') })
        }
        .justifyContent(FlexAlign.End)
        .width(StyleConstants.FULL_WIDTH)
        .height($r('app.float.icon_row_height'))

        Scroll() {
          Column() {
            this.Avatar()
            this.CommonFunctions()
            this.MoreFunction()
          }
          .height('100%')
        }
        .scrollBar(BarState.Off)
      }
      .padding({
        left: $r('app.float.vp_sixteen'),
        right: $r('app.float.vp_sixteen'),
        top: this.topRectHeight
      })
    }
  }
}