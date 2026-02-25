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

import { CommonConstants, NavData, NavItemComp, ToggleComp } from '../../common/Index';
import { CalendarComp } from '../components/CalendarComp';
import { Constants } from '../constants/Constants';
import { MenstruationNavList, PregnancyNavList, ParentingNavList } from '../model/NavModel';
import { specialDayData, MenstruationDayList, PregnancyDayList, ParentingDayList } from '../model/SpecialDayModel';

@Component
export struct RecordPage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @State navList: NavData[] = [];
  @State specialDayList: specialDayData[] = [];
  @State currYear: number = new Date().getFullYear();
  @State currMonth: number = new Date().getMonth() + 1;
  patternList: string[] = [Constants.MENSES_NAME, Constants.PREGNANT_NAME, Constants.PARENTING_NAME];
  @Provide @Watch('changeCurrPattern') currPattern: string = Constants.MENSES_NAME;
  uiContext: UIContext = this.getUIContext();

  aboutToAppear() {
    this.changeCurrPattern()
  }

  changeCurrPattern() {
    if (this.currPattern === Constants.MENSES_NAME) {
      this.navList = MenstruationNavList;
      this.specialDayList = MenstruationDayList;
    }
    if (this.currPattern === Constants.PREGNANT_NAME) {
      this.navList = PregnancyNavList;
      this.specialDayList = PregnancyDayList;
    }
    if (this.currPattern === Constants.PARENTING_NAME) {
      this.navList = ParentingNavList;
      this.specialDayList = ParentingDayList;
    }
  }

  @Builder
  listBuilder(title: string) {
    if (title === '大姨妈来了') {
      ToggleComp()
    } else if (title === '日记') {
      Image($r('app.media.photo_camera'))
        .width(CommonConstants.ICON_SIZE_18)
        .fillColor(CommonConstants.MAIN_COLOR)
    } else if (title === '心情') {
      Row({ space: CommonConstants.PADDING }) {
        Image($r('app.media.sentiment_excited'))
          .width(CommonConstants.ICON_SIZE_18)
          .fillColor(CommonConstants.MAIN_COLOR)
        Image($r('app.media.sentiment_satisfied'))
          .width(CommonConstants.ICON_SIZE_18)
          .fillColor(CommonConstants.MAIN_COLOR)
        Image($r('app.media.sentiment_neutral'))
          .width(CommonConstants.ICON_SIZE_18)
          .fillColor(CommonConstants.MAIN_COLOR)
        Image($r('app.media.sentiment_dissatisfied'))
          .width(CommonConstants.ICON_SIZE_18)
          .fillColor(CommonConstants.MAIN_COLOR)
      }
    } else {
      Image($r('app.media.add_circle'))
        .width(CommonConstants.ICON_SIZE_18)
        .fillColor(CommonConstants.MAIN_COLOR)
    }
  }

  build() {
    Column() {
      Stack() {
        Row() {
          Row() {
            Image($r('app.media.arrow_back'))
              .width(CommonConstants.ICON_SIZE_18)
            Text(`${this.currYear}年${this.currMonth}月`)
              .fontColor(CommonConstants.MAIN_COLOR)
              .fontSize(CommonConstants.FONT_SIZE_14)
          }

          Column() {
            Image($r('app.media.leaderboard'))
              .width(CommonConstants.ICON_SIZE_18)
            Text('分析')
              .fontSize(CommonConstants.FONT_SIZE_12)
              .fontColor(CommonConstants.MAIN_COLOR)
          }
        }
        .width(CommonConstants.FULL_WIDTH)
        .justifyContent(FlexAlign.SpaceBetween)

        Row({ space: CommonConstants.PADDING }) {
          ForEach(this.patternList, (item: string) => {
            Text(item)
              .fontSize(this.currPattern === item ? CommonConstants.FONT_SIZE_16 : CommonConstants.FONT_SIZE_12)
              .fontColor(CommonConstants.MAIN_COLOR)
              .fontWeight(this.currPattern === item ? CommonConstants.FONT_WEIGHT_SEVEN :
              CommonConstants.FONT_WEIGHT_FOUR)
              .onClick(() => {
                this.uiContext.animateTo({ duration: CommonConstants.ANIMATION_DURATION }, () => {
                  this.currPattern = item;
                })
              })
          }, (item: string) => item)
        }
      }
      .width(CommonConstants.FULL_WIDTH)
      .padding(CommonConstants.PADDING)

      List() {
        ListItem() {
          Column() {
            CalendarComp({ currYear: this.currYear, currMonth: this.currMonth })
            Divider().color(CommonConstants.MAIN_COLOR)
            Row({ space: CommonConstants.PADDING }) {
              ForEach(this.specialDayList, (item: specialDayData) => {
                Row({ space: CommonConstants.PADDING / 2 }) {
                  Column().width(10).height(10)
                    .backgroundColor(item.color)
                    .borderRadius(3)
                  Text(item.title)
                    .fontSize(CommonConstants.FONT_SIZE_12)
                    .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
                }
              })
              Blank()
              Image($r('app.media.arrow_forward')).width(CommonConstants.ICON_SIZE_14)
                .fillColor(CommonConstants.MAIN_COLOR_LIGHT)
            }
            .backgroundColor(CommonConstants.WHITE_COLOR)
            .padding(CommonConstants.PADDING)
            .width(CommonConstants.FULL_WIDTH)
          }
        }

        ListItem() {
          Column() {
            ForEach(this.navList, (item: NavData, index: number) => {
              NavItemComp({
                navItem: item,
                isLine: index !== this.navList.length - 1,
                isArrowForward: item.title === '日记',
                customBuilderParam: () => {
                  this.listBuilder(item.title)
                }
              })
            })
          }
        }
        .margin(CommonConstants.PADDING)
        .backgroundColor(CommonConstants.WHITE_COLOR)
        .borderRadius(CommonConstants.FILLET)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .alignItems(HorizontalAlign.Start)
    .width(CommonConstants.FULL_WIDTH)
    .height(CommonConstants.FULL_HEIGHT)
    .padding({ top: this.statusBarHeight })
  }
}

