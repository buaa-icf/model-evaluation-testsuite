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

import { PageHeaderComp, CommonConstants } from '../../common/Index';

interface listData {
  image: ResourceStr
  title: string
  secondTitle?: string
  subTitle?: string
}

@Component
export struct MessagePage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  list: listData[] = [
    {
      image: $r('app.media.ic_product01'),
      title: '活动呀',
      secondTitle: '活动中心奖励即将失效',
      subTitle: '7-11',
    },
    {
      image: $r('app.media.ic_product02'),
      title: '中心医院',
      secondTitle: '月经推迟几天能以做早孕检测？超过“7天”注意啦',
      subTitle: '2-4',
    },
    {
      image: $r('app.media.ic_product03'),
      title: 'APP服务',
      secondTitle: '安全登录提醒',
      subTitle: '6-14',
    },
    {
      image: $r('app.media.ic_product04'),
      title: '互动消息'
    },
    {
      image: $r('app.media.food'),
      title: '活动消息'
    }
  ]

  build() {
    NavDestination() {
      Column() {
        PageHeaderComp({
          title: '消息',
          backAction: () => {
            this.pageInfos.pop()
          }
        })
        List() {
          ForEach(this.list, (item: listData, index: number) => {
            ListItem() {
              Column() {
                Row({ space: CommonConstants.PADDING }) {
                  Image(item.image).width(40).height(40)
                    .borderRadius(20)
                  Column({ space: CommonConstants.PADDING / 2 }) {
                    Row() {
                      Text(item.title)
                      Blank()
                      Text(item.subTitle)
                        .fontSize(CommonConstants.FONT_SIZE_12)
                        .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
                    }
                    .width(CommonConstants.FULL_WIDTH)
                    .padding({ right: CommonConstants.PADDING })

                    Text(item.secondTitle)
                      .fontSize(CommonConstants.FONT_SIZE_12)
                      .fontColor(CommonConstants.MAIN_COLOR_LIGHT)
                  }
                  .layoutWeight(1)
                  .alignItems(HorizontalAlign.Start)
                  .padding({ top: CommonConstants.PADDING, bottom: CommonConstants.PADDING })
                }
                .padding({ left: CommonConstants.PADDING })
                .height(64)
                Divider().color(CommonConstants.MAIN_COLOR_LIGHT)
              }
            }
            .backgroundColor(CommonConstants.WHITE_COLOR)
            .swipeAction({ end: this.itemDelete() })
          })
        }
        .layoutWeight(1)
        .width(CommonConstants.FULL_WIDTH)
      }
      .padding({ top: this.statusBarHeight })
    }
    .hideTitleBar(true)
    .backgroundColor(CommonConstants.MAIN_BACKGROUND_COLOR)
  }

  @Builder
  itemDelete() {
    Row() {
      Text('删除')
        .fontColor(CommonConstants.WHITE_COLOR)
    }
    .width(64)
    .justifyContent(FlexAlign.Center)
    .height(CommonConstants.FULL_HEIGHT)
    .backgroundColor(Color.Red)
  }
}

