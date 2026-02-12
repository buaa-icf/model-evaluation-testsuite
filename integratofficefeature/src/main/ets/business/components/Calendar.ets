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

@Observed
class LunarDate {
  // 阴历日期的属性
  public year?: number;
  public month?: number;
  public day?: number;
  // 是否是闰年
  public isLeapMonth?: boolean;
}

@Observed
export class CJDateItem {
  fullYear: number = 0;
  month: number = 0;
  date: number = 0;
  week?: number;
  time?: number;
  lunarDate?: LunarDate;
  isPre?: boolean; // 是否是上一个月的 / 在startDate 之前
  isNext?: boolean; // 是否是下一个月的 / 在endDate 之后
  isToday?: boolean; // 是否是今天
  constructor(date: Date, isPre?: boolean, isNext?: boolean) {
    if (date) {
      this.fullYear = date.getFullYear();
      this.month = date.getMonth();
      this.date = date.getDate();
      this.week = date.getDay();
      this.time = date.getTime();
    }
    this.isPre = isPre;
    this.isNext = isNext;
  }

  equalDay(other: CJDateItem | number): boolean {
    if (typeof other === 'number') {
      other = new CJDateItem(new Date(other));
    }
    if (other) {
      if (this.fullYear === other.fullYear &&
        this.month === other.month &&
        this.date === other.date) {
        return true;
      }
      return false;
    }
    return false;
  }

  //日期比较
  compareDay(other: CJDateItem | number): number {
    if (typeof other === 'number') {
      let temp = new Date(other);
      other = new CJDateItem(new Date(temp.getFullYear(), temp.getMonth(), temp.getDate()));
    }
    if (other) {
      if (this.fullYear < other.fullYear) {
        return -1;
      } else if (this.fullYear > other.fullYear) {
        return 1;
      } else {
        if (this.month < other.month) {
          return -1;
        } else if (this.month > other.month) {
          return 1;
        } else {
          return this.date - other.date;
        }
      }
    }
    return 0;
  }

  //大于日期
  bigThan(other: CJDateItem | number, hasEqual: boolean = false) {
    if (!other) {
      return false;
    }
    if (typeof other === 'number') {
      other = new CJDateItem(new Date(other));
    }
    if (other) {
      if (this.fullYear > other.fullYear) {
        return true;
      } else if (this.fullYear < other.fullYear) {
        return false;
      } else {
        if (this.month > other.month) {
          return true;
        } else if (this.month < other.month) {
          return false;
        } else {
          if (hasEqual) {
            return this.date >= other.date;
          } else {
            return this.date > other.date;
          }
        }
      }
    }
    return false;
  }

  // 小于日期
  smallThan(other: CJDateItem | number, hasEqual: boolean = false) {
    if (!other) {
      return false;
    }
    if (typeof other === 'number') {
      other = new CJDateItem(new Date(other));
    }
    if (other) {
      if (this.fullYear > other.fullYear) {
        return false;
      } else if (this.fullYear < other.fullYear) {
        return true;
      } else {
        if (this.month > other.month) {
          return false;
        } else if (this.month < other.month) {
          return true;
        } else {
          if (hasEqual) {
            return this.date <= other.date;
          } else {
            return this.date < other.date;
          }
        }
      }
    }
    return false;
  }
}

let dates: Array<CJDateItem> = [];
let selectWeekHeight: number = 0;

@Component
export struct VariableCalendar {
  @State @Watch('WatchTitle') title: string = '';
  @State hasPre: boolean = false;
  @State hasNext: boolean = false;
  @State @Watch('WatchSelectItem') selectItem: CJDateItem = new CJDateItem(new Date());
  @State today: Date = new Date(); // 当天
  @State dates: Array<CJDateItem> = []; // 计算的总加载
  @State currMonth: number = this.today.getMonth();
  @State currYear: number = this.today.getFullYear();
  @State private startDay: Date = new Date(
    this.today.getFullYear(),
    this.today.getMonth(),
    1
  ); // 当前显示的月份的第一天
  @State private startDate: Date = new Date(1970, 0, 1); // 开始日期
  @State private endDate: Date = new Date(this.today.getFullYear() + 10, 11, 31); // 截止日期
  private weeks: string[] = ['日', '一', '二', '三', '四', '五', '六']; // 星期标题
  private panOption: PanGestureOptions = new PanGestureOptions({ direction: PanDirection.Left | PanDirection.Right });
  private scroller: Scroller = new Scroller();
  @State currentYOffset: number = 0;
  @State calendarHeight: number = 320;
  @State offsetY: number = 0;
  @State offsetX: number = 0;
  @State secondOffsetY: number = 0;
  private swiperController: SwiperController = new SwiperController();
  getSelectItem = (item: CJDateItem) => {
  };
  getYearAndMonth = (title: string) => {
  };

  WatchSelectItem(item: CJDateItem) {
    this.getSelectItem(this.selectItem);
  }

  WatchTitle() {
    this.getYearAndMonth(this.title);
  }

  aboutToAppear() {
    this.initAttr();
    if (!this.selectItem) {
      let temp = new CJDateItem(this.today);
      this.selectItem = temp;
    }
    this.calcDatas();
  }

  initAttr() {
    this.today = new Date(
      this.today.getFullYear(),
      this.today.getMonth(),
      this.today.getDate(),
    );
    // 开始日期
    if (!this.startDate) {
      this.startDate = new Date(1970, 0, 1);
    } else {
      this.startDate = new Date(this.startDate.getFullYear(), this.startDate.getMonth(), this.startDate.getDate());
    }
    // 截止日期
    if (!this.endDate) {
      this.endDate = new Date(this.today.getFullYear() + 10, 11, 31);
    } else {
      this.endDate = new Date(this.endDate.getFullYear(), this.endDate.getMonth(), this.endDate.getDate());
    }
  }

  //上一个月
  private preMonth() {
    this.dates = [];
    this.startDay.setMonth(this.startDay.getMonth() - 1);
    this.calcDatas();
  }

  //下一个月
  private nextMonth() {
    this.dates = [];
    this.startDay.setMonth(this.startDay.getMonth() + 1);
    this.calcDatas();
  }

  //具体计算
  private calcDatas() {
    const startDay = this.startDay;
    this.currMonth = startDay.getMonth();
    this.currYear = startDay.getFullYear();
    this.title = `${startDay.getFullYear()}年${startDay.getMonth() + 1}月`;
    startDay.setDate(1);
    if (startDay.getFullYear() < this.startDate.getFullYear() ||
      (startDay.getFullYear() === this.startDate.getFullYear() &&
        startDay.getMonth() <= this.startDate.getMonth())) {
      this.hasPre = false;
    } else {
      this.hasPre = true;
    }
    if (startDay.getFullYear() > this.endDate.getFullYear() ||
      (startDay.getFullYear() === this.endDate.getFullYear() &&
        startDay.getMonth() >= this.endDate.getMonth())) {
      this.hasNext = false;
    } else {
      this.hasNext = true;
    }
    // 计算第一个月
    // 获取第一个月总天数
    let endDay: Date = new Date(
      startDay.getFullYear(),
      startDay.getMonth() + 1,
      0, 23, 59, 59);
    let tempDate: Date = new Date(
      startDay.getFullYear(),
      startDay.getMonth(),
      startDay.getDate()
    );
    const count = endDay.getDate();
    const preCount = startDay.getDay();
    const nextCount = 6 - endDay.getDay();
    const finilCount = count + preCount + nextCount;
    // 补齐上一个月
    tempDate.setDate(tempDate.getDate() - preCount);
    // 添加日期
    for (let index = 0; index < finilCount; index++) {
      let item = new CJDateItem(
        tempDate,
        (index < preCount ? true : false) || this.startDate.getTime() > tempDate.getTime(),
        (index >= preCount + count ? true : false) || this.endDate.getTime() < tempDate.getTime()
      );
      this.dates.push(item);
      tempDate.setDate(tempDate.getDate() + 1);
      dates = this.dates;
    }
  }

  //切换月
  @Builder
  CusTopLayout() {
    Row() {
      Column() {
        Image($r('sys.media.ohos_ic_public_arrow_left'))
          .width(28)
          .fillColor(this.hasPre ? '#252a34' : '#9E9E9E')
          .aspectRatio(1);
      }
      .justifyContent(FlexAlign.Center)
      .height('100%')
      .aspectRatio(1)
      .onClick(() => {
        if (this.hasPre) {
          this.preMonth();
        }
      });

      Blank();
      Row() {
        Text(this.title)
          .fontSize(18)
          .fontColor('#252a34');
      };

      Blank();
      Column() {
        Image($r('sys.media.ohos_ic_public_arrow_right'))
          .fillColor(this.hasNext ? '#252a34' : '#9E9E9E')
          .width(28)
          .aspectRatio(1);
      }
      .justifyContent(FlexAlign.Center)
      .height('100%')
      .aspectRatio(1)
      .onClick(() => {
        if (this.hasNext) {
          this.nextMonth();
        }
      });
    }
    .width('100%')
    .height(50);
  }

  build() {
    Column() {
      Column() {
        this.CusTopLayout();
        Row() {
          ForEach(this.weeks, (item: string, index) => {
            Text(item)
              .textAlign(TextAlign.Center)
              .fontColor('#9E9E9E')
              .fontSize(13)
              .layoutWeight(1);
          });
        }
        .height(40);
      }
      .zIndex(99)
      .backgroundColor(Color.White);

      Column() {

        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.dates, (item: CJDateItem, index: number) => {
            CalenderCell({
              item: item,
              today: this.today.getTime(),
              selectItem: $selectItem,
              hasPre: this.hasPre,
              hasNext: this.hasNext,
              cellClick: (item: CJDateItem) => {
                if (item.isPre) {
                  this.preMonth();
                } else if (item.isNext) {
                  this.nextMonth();
                }
              }
            })
              .width(`14.28%`)
              // .backgroundColor(Color.White)
              .onAreaChange((oldValue: Area, newValue: Area) => {
                if (item.equalDay(this.selectItem)) {
                  this.currentYOffset = Number(newValue.position.y);
                  selectWeekHeight = this.currentYOffset;
                }
              });
          }, (item: CJDateItem) => JSON.stringify(item));
        }
        .width('100%')
        .height(this.calendarHeight)
        .offset({ x: this.offsetX, y: this.offsetY })
        .backgroundColor(Color.White)
        // 左右拖动触发该手势事件
        .parallelGesture(
          PanGesture(this.panOption)
            .onActionUpdate((event: GestureEvent) => {
              if (event) {
                this.offsetX = event.offsetX;
              }
            })
            .onActionEnd((event: GestureEvent) => {
              if (event) {
                this.getUIContext().animateTo({
                  curve: Curve.Smooth
                }, () => {
                  // 左右滑动
                  if (Number(event.offsetX) > 160) {
                    this.preMonth();
                    this.offsetX = 0;
                  } else {
                    this.offsetX = 0;
                  }
                  if (event.offsetX < -160) {
                    this.nextMonth();
                    this.offsetX = 0;
                  } else {
                    this.offsetX = 0;
                  }
                });
              }
            })
        );
      }
      .zIndex(1);
    }
    .width('100%');
  }
}

@Component
struct CalenderCell {
  today: number = -1; // 今日时间戳
  @Link selectItem: CJDateItem;
  @Prop hasPre: boolean;
  @Prop hasNext: boolean;
  @ObjectLink item: CJDateItem;
  cellClick: (item: CJDateItem) => void = () => {
  };
  disableClick: (item: CJDateItem) => void = () => {
  };

  getItemColor(): ResourceColor {
    if (this.item.isPre) {
      return '#9E9E9E';
    } else if (this.item.isNext) {
      return '#9E9E9E';
    } else if (this.item.equalDay(this.selectItem)) {
      return '#FFFFFF';
    } else if (this.item.time === this.today) {
      return '#03A9F4';
    }
    return '#252a34';
  }

  //默认布局
  @Builder
  CellLayout() {
    Stack() {
      if (this.item.equalDay(this.selectItem)) {
        Column() {
        }
        .height('80%')
        .clip(true)
        .aspectRatio(1)
        .borderRadius(999)
        .backgroundColor('#03A9F4');
      }
      Text(this.item.date + '')
        .fontSize(18)
        .fontColor(this.getItemColor());
    }
    .width('100%');
  }

  build() {
    Column() {
      this.CellLayout();
    }
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .aspectRatio(1)
    .onClick(() => {
      if (this.item.isNext) {
        if (!this.hasNext) {
          if (this.disableClick) {
            this.disableClick(this.item);
          }
          return;
        }
      }
      if (this.item.isPre) {
        if (!this.hasPre) {
          if (this.disableClick) {
            this.disableClick(this.item);
          }
          return;
        }
      }
      this.selectItem = this.item;

      if (this.cellClick) {
        this.cellClick(this.item);
      }
      for (let i = 0; i < dates.length; i++) {
        if (this.selectItem.date === dates[i].date && this.selectItem.month === dates[i].month) {
          selectWeekHeight = Math.floor(i / 7) * 50;
        }
      }
    });
  }
}