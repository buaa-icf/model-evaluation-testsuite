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

import { CommonConstants } from '../../common/Index';
import { Constants } from '../constants/Constants';
import { CalendarData } from '../model/CalendarModel';

@Component
export struct CalendarComp {
  weeksList: string[] = ['日', '一', '二', '三', '四', '五', '六'];
  @State dayData: CalendarData[] = [];
  @State today: Date = new Date(); // 当天
  nowYear: number = this.today.getFullYear();
  nowMonth: number = this.today.getMonth() + 1;
  nowDate: number = this.today.getDate();
  @State selectedDay: number = 1;
  @Link @Watch('changeDayData') currYear: number;
  @Link @Watch('changeDayData') currMonth: number;
  @State currDate: number = new Date().getDate();
  @State startDay: Date = new Date(this.nowYear, this.today.getMonth(), 1) // 当前显示的月份的第一天
  private panOption: PanGestureOptions = new PanGestureOptions({ direction: PanDirection.Left | PanDirection.Right });
  @State offsetX: number = 0;
  @Consume @Watch('changeCurrPattern') currPattern: string;
  uiContext: UIContext = this.getUIContext();

  aboutToAppear(): void {
    this.getDayData(this.currYear, this.currMonth);
    this.selectedDay = this.nowDate;
  }

  getDayData(year: number, month: number) {
    const currPattern = this.currPattern;
    // 假设怀孕/生小孩都是当前日期
    const nowDay = new Date(`${this.nowYear}-${this.nowMonth}-${this.nowDate}`).getTime();
    this.dayData = [];
    const dayNum = new Date(year, month, 0).getDate();
    for (let i = 1; i <= dayNum; i++) {
      const obj: CalendarData = {
        isMenes: false,
        isForecastMenes: false,
        isOvulation: false,
        isEarlyPregnancy: false,
        isMidPregnancy: false,
        isLatePregnancy: false,
        isParenting: false,
        date: i
      }
      if (currPattern === Constants.MENSES_NAME) { // 经期
        obj.isMenes = (this.nowYear === this.currYear && this.nowMonth === this.currMonth) ?
        Constants.MENSES_DATE.includes(i) : false;
        obj.isForecastMenes = Constants.FORECAST_MENSES_DATE.includes(i);
        obj.isOvulation = Constants.OVULATION_DATE.includes(i);
      }
      if (currPattern === Constants.PREGNANT_NAME) { // 孕期
        const thirteenTime = 13 * 7 * 24 * 60 * 60 * 1000; // 13周时间戳 毫秒级
        const twentySevenTime = 27 * 7 * 24 * 60 * 60 * 1000; // 27周时间戳 毫秒级
        const fortyTime = 40 * 7 * 24 * 60 * 60 * 1000; // 40周时间戳 毫秒级
        const DValue = new Date(`${this.currYear}-${this.currMonth}-${i}`).getTime() - nowDay; // 差值
        if(DValue > 0 && DValue <= thirteenTime) { // 孕早期
          obj.isEarlyPregnancy = true;
        }
        if(DValue > thirteenTime && DValue <= twentySevenTime) { // 孕中期
          obj.isMidPregnancy = true;
        }
        if(DValue > twentySevenTime && DValue <= fortyTime) { // 孕晚期
          obj.isLatePregnancy = true;
        }
      }
      if (currPattern === Constants.PARENTING_NAME) { // 育儿
        obj.isParenting = new Date(`${this.currYear}-${this.currMonth}-${i}`).getTime() > nowDay;
      }
      this.dayData.push(obj);
    }
  }

  changeCurrPattern() {
    // 返回当天
    this.startDay = new Date(this.nowYear, this.today.getMonth(), 1)
    this.currYear = this.today.getFullYear();
    this.currMonth = this.today.getMonth() + 1;
    this.getDayData(this.currYear, this.currMonth)
  }

  getOffsetColumn(date: Date): number {
    // 正好对应前面需要空的列数
    return date.getDay();
  }

  changeDayData() {
    this.getDayData(this.currYear, this.currMonth);
  }

  getFontColor(itemData: CalendarData): string {
    // 经期
    if(itemData.isOvulation) {
      return Constants.OVULATION_COLOR;
    }
    if(itemData.isMenes || itemData.isForecastMenes) {
      return CommonConstants.WHITE_COLOR;
    }
    // 孕期
    if(itemData.isEarlyPregnancy) {
      return Constants.EARLY_PREGNANCY_COLOR;
    }
    if(itemData.isMidPregnancy) {
      return Constants.MID_PREGNANCY_COLOR;
    }
    if(itemData.isLatePregnancy) {
      return Constants.LATE_PREGNANCY_COLOR;
    }
    // 育儿
    if (itemData.isParenting) {
      return Constants.POSTPARTUM_COLOR
    }
    return Constants.CALENDAR_NUM_COLOR;
  }

  build() {
    Column() {
      Flex({
        justifyContent: FlexAlign.SpaceAround
      }) {
        ForEach(this.weeksList, (item: string) => {
          Text(item)
            .fontSize(CommonConstants.FONT_SIZE_12)
            .fontColor(CommonConstants.MAIN_COLOR)
        })
      }

      Divider().color(CommonConstants.MAIN_COLOR)
      Row() {
        GridRow({
          columns: this.weeksList.length,
          gutter: CommonConstants.PADDING / 2
        }) {
          ForEach(this.dayData, (item: CalendarData, index: number) => {
            GridCol({
              offset: index === 0 ? this.getOffsetColumn(new Date(`${this.currYear}-${this.currMonth}-01`)) : 0
            }) {
              Column() {
                Text(`${item.date}`)
                  .fontColor(this.getFontColor(item))
                  .textAlign(TextAlign.Center)
                if (item.date === this.currDate && this.nowYear === this.currYear && this.nowMonth === this.currMonth &&
                  this.nowDate === this.currDate) {
                  Text('今天')
                    .fontSize(CommonConstants.FONT_SIZE_12)
                    .fontColor((item.isMenes || item.isForecastMenes) ? CommonConstants.WHITE_COLOR :
                    CommonConstants.MAIN_COLOR)
                    .width(CommonConstants.FULL_WIDTH)
                    .textAlign(TextAlign.Center)
                    .position({ y: 28 })
                }
              }
              .borderRadius(CommonConstants.FILLET / 2)
              .width(Constants.CALENDAR_SIZE)
              .height(Constants.CALENDAR_SIZE)
              .justifyContent(FlexAlign.Center)
              .backgroundColor(item.isMenes ? Constants.MENSES_COLOR :
                (item.isForecastMenes ? Constants.FORECAST_MENSES_COLOR : CommonConstants.WHITE_COLOR))
              .border({
                width: 1,
                color: this.selectedDay === item.date ? Constants.CALENDAR_NUM_SELECT_COLOR :
                CommonConstants.WHITE_COLOR
              })
              .onClick(() => {
                this.selectedDay = item.date;
              })
            }
          })
        }
        .offset({ x: this.offsetX })
        .parallelGesture(
          PanGesture(this.panOption)
            .onActionUpdate((event: GestureEvent) => {
              if (event) {
                this.offsetX = event.offsetX;
              }
            })
            .onActionEnd((event: GestureEvent) => {
              if (event) {
                this.uiContext.animateTo({
                  curve: Curve.Smooth
                }, () => {
                  // 左右滑动
                  if (Number(event.offsetX) > Constants.CALENDAR_OFFSET_X) { // 上个月
                    this.startDay.setMonth(this.startDay.getMonth() - 1)
                  }
                  if (event.offsetX < -Constants.CALENDAR_OFFSET_X) { // 下个月
                    this.startDay.setMonth(this.startDay.getMonth() + 1)
                  }
                  const startDay = this.startDay;
                  this.currYear = startDay.getFullYear();
                  this.currMonth = startDay.getMonth() + 1;
                  this.offsetX = 0;
                })
              }
            })
        )
      }
      .backgroundColor(CommonConstants.WHITE_COLOR)
    }
  }
}


