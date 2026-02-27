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

import { CommonDataSource, StyleConstants } from '../../common';
import { NewsData } from '../viewmodel/NewsModel';

const swiperImage: Resource[] = [
  $r('app.media.ic_banner01'),
  $r('app.media.ic_banner02'),
  $r('app.media.ic_banner03'),
  $r('app.media.ic_banner04')
]

@Component
export struct News {
  @State message: string = 'Hello World'
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  classify: string[] = ['头条', '体育', '时政', '经济', '文化', '民生', '社会']
  searchSwiper: string[] = ['科技强xx省', '两会', '文化强xx省', '党校学习']
  @State titleIndex: number = 0;
  @State activityTitleIndex: number = 0;
  private step: number = 6
  private loop: number = Number.POSITIVE_INFINITY
  private fromStart: boolean = true
  @State marqueeText: string = 'Running Marquee Running Marquee Running Marquee'
  @State src: string = ''
  private dataSource = new CommonDataSource<NewsData>([])
  @Consume('pageStack') pageStack: NavPathStack;

  aboutToAppear(): void {
    for (let index = 0; index < 1000; index++) {
      this.dataSource.pushData({} as NewsData)
    }
  }

  @Builder
  Title() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceEvenly }) {
      Text('xx日报')//.aspectRatio(1)
        .height('24vp')

      Row() {
        Image($r('app.media.ic_search'))
          .width('20vp')
          .height('20vp')
          .margin({
            left: ('12vp'),
            right: ('8vp')
          })
        Swiper() {
          ForEach(this.searchSwiper, (item: string) => {
            Column() {
              Text(item)
                .fontSize(14)
                .fontColor(Color.Black)
            }
            .alignItems(HorizontalAlign.Start)
          }, (item: string) => JSON.stringify(item))
        }
        .autoPlay(true)
        .loop(true)
        .vertical(true)
        .indicator(false)
      }
      .width('50%')
      .height('24vp')
      .borderRadius($r('sys.float.account_list_corner_radius'))
      .backgroundColor(Color.White)

      Image($r('app.media.ic_scan'))
        .aspectRatio(1)
        .height('24vp')
    }
  }

  @Builder
  Classify() {
    Flex({ justifyContent: FlexAlign.SpaceBetween }) {
      ForEach(this.classify, (item: string, index?: number) => {
        Text(item)
          .fontSize(16)
          .opacity(this.titleIndex === index ? 1 : 0.8)
          .fontWeight(this.titleIndex === index ? 700 : 400)
          .fontColor(Color.White)
          .onClick(() => {
            if (index !== undefined) {
              this.titleIndex = index;
            }
          })
      }, (item: string) => JSON.stringify(item))

      Row() {
        Image($r('app.media.plus'))
          .width('16vp')
          .height('16vp')
          .margin({
            left: ('2vp'),
            right: ('2vp')
          })
      }
      .onClick(() => {
        this.pageStack.pushPathByName('AllClass', null)
      })

    }
    .margin({ top: '8vp', bottom: '12vp' })
    .width('100%')
  }

  @Builder
  noticeTitle() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Text('●').width('5%')
      Marquee({
        start: true,
        step: this.step,
        loop: this.loop,
        fromStart: this.fromStart,
        src: this.marqueeText + this.src
      })
        .onClick(() => {
          //this.pageStack.pushPathByName('Notice',null)
        })
        .width('90%')
        .margin({ left: 5, right: 5 })
    }.width('100%')
    .margin({ bottom: '4vp', top: '8vp' })
  }

  @Builder
  CustomSwiper() {
    Swiper() {
      ForEach(swiperImage, (item: string) => {
        Image(item)
          .width('100%')
          .aspectRatio(2.25)
          .borderRadius($r('sys.float.account_list_corner_radius'))
          .backgroundColor(Color.White)
      }, (item: string) => JSON.stringify(item))
    }
    .autoPlay(true)
    .itemSpace(this.currentBreakpoint === 'sm' ? 0 : '14vp')
    .width('100%')
    .indicator(this.currentBreakpoint === 'sm')
    .displayCount(this.currentBreakpoint === 'lg' ? 3 : (this.currentBreakpoint === 'md' ? 2 : 1))
    .margin({ top: ('12vp'), bottom: ('12vp') })
  }

  @Builder
  FastNews() {
    Row() {
      Text('快讯')
        .height('45vp')
        .width('45vp')
        .fontColor(Color.Red)

      Divider()
        .vertical(true)
        .color(Color.Grey)
        .height(22)
        .opacity(0.6)
        .margin({ left: 8, right: 8 })
        .foregroundColor(Color.Black)

      Swiper() {
        ForEach(this.searchSwiper, (item: string) => {
          Column() {
            Text(item)
              .fontSize(14)
              .fontColor(Color.Black)
          }
          .alignItems(HorizontalAlign.Center)
          .justifyContent(FlexAlign.Center)
        }, (item: string) => JSON.stringify(item))
      }
      .height('45vp')
      .autoPlay(true)
      .loop(true)
      .vertical(true)
      .indicator(false)
    }
    .height('55vp')
    .width('100%')
    .padding('12vp')
    .margin({ bottom: '6vp', top: '6vp' })
    .backgroundColor(Color.White)
    .borderRadius($r('sys.float.account_list_corner_radius'))
  }

  @Builder
  NewsDetail() {
    Column() {
      Row() {
        Column() {
          Text('文章标题').backgroundColor(Color.Transparent).fontSize(20)
          Row() {
            Text('原创').borderColor(Color.Blue).borderRadius('12').fontColor(Color.Blue).margin({ right: '12vp' })
            Text('5分钟前').align(Alignment.Start).fontSize(14)
          }
          .width('100%')
          .justifyContent(FlexAlign.Start)
          .margin({ top: '8vp' })
        }
        .width('60%')

        Image($r('app.media.preview')).width('30%').height('60%')
          .borderRadius('8')
      }
      .width('100%')
      .height('80vp')
      .onClick(() => {
        this.pageStack.pushPathByName('NewsContent', null)
      })

      Divider().strokeWidth(1)
    }
    .width('100%')
  }

  @Builder
  News() {
    List({ space: '12vp' }) {
      LazyForEach(this.dataSource, () => {
        ListItem() {
          this.NewsDetail()
        }
        .margin({ left: '6vp', right: '6vp' })
        .onClick(() => {

        })
      }, (item: NewsData) => JSON.stringify(item))
    }
    // .margin({ left: '-6vp', right: '-6vp' })
    .scrollBar(BarState.Off)
    .listDirection(Axis.Vertical)
    .lanes(1)

  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Top }) {
        Image($r('app.media.ic_app_background'))
          .width(StyleConstants.FULL_WIDTH)
          .height('222vp')
          .objectFit(ImageFit.Auto)
        Flex({ direction: FlexDirection.Column }) {
          this.Title()
          Scroll() {
            Column() {
              this.Classify()
              this.noticeTitle()
              Divider().strokeWidth(1)
              this.CustomSwiper()
              Divider().strokeWidth(1)
              this.FastNews()
              Divider().strokeWidth(1).margin('5vp')
              this.News()
            }
          }
          .scrollBar(BarState.Off)
        }
        .margin({ top: '16vp', left: '6vp', right: '8vp' })
      }
      .width('100%')
    }.hideTitleBar(true)

  }
}
