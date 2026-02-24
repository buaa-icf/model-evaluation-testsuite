/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

import { NavItem } from '../../commons/basic/components/NavItem';
import { CommonConstants } from '../../commons/basic/constants/CommonConstants';
import { Nav, navInfo } from '../../commons/basic/model/NavModel';
import { RouterMange } from '../../commons/router/utils/RouterMange';
import { HeaderConstants } from '../constants/HeaderConstants';
import { Major, majorInfo } from '../model/MajorModel';
import { MajorList } from '../components/MajorList';
import { FunctionGrid } from '../components/FunctionGrid';

@Component
export struct MinePage {
  @Consume('topRectHeight') topRectHeight: string
  navSList: navInfo[] = Nav.getNavList();
  majorList: majorInfo[] = Major.getMajorList();
  @StorageProp('avoidArea') topHeight: number = 0;

  @Builder
  header() {
    Flex() {
      Row({ space: 20 }) {
        Image($r('app.media.settings'))
          .width(20)
          .height(20)
          .fillColor(Color.Black)
          .onClick(() => {
            RouterMange.pushPathByName('SettingsPage', null)
          })
        Image($r('app.media.support'))
          .width(20)
          .height(20)
          .fillColor(Color.Black)
      }
      .width(CommonConstants.COLUMN_WIDTH)
      .height(20)
      .justifyContent(FlexAlign.End)
      .padding({ top: this.topRectHeight})
    }
    .padding({
      top: CommonConstants.MAIN_PADDING,
      left: CommonConstants.MAIN_PADDING,
      right: CommonConstants.MAIN_PADDING,
      bottom: (CommonConstants.MAIN_PADDING) * 2
    })
    .width(CommonConstants.COLUMN_WIDTH)
  }

  @Builder
  navBuilder() {
    Column({ space: CommonConstants.PUBLIC_SPACE }) {
      List() {
        ForEach(this.navSList, (item: navInfo, index: number) => {
          ListItem() {
            NavItem({ itemData: item })
          }
        }, (item: navInfo) => item.id)
      }
      .borderRadius(CommonConstants.BORDER_RADIUS)
      .clip(true)
    }
    .alignItems(HorizontalAlign.Start)
    .width(CommonConstants.COLUMN_WIDTH)
  }

  build() {
    Flex({ direction: FlexDirection.Column }) {
      this.header()
      List({ space: CommonConstants.PUBLIC_SPACE * 2 }) {
        ListItem() {
          Row({ space: CommonConstants.MAIN_PADDING }) {
            Image($r("app.media.mi_people"))
              .width(HeaderConstants.PIC_HEIGHT)
              .height(HeaderConstants.PIC_WIDTH)
              .margin({ right: CommonConstants.MAIN_PADDING })
            List() {
              ListItem() {
                Text(`用户`)
                  .fontWeight(FontWeight.Bold)
                  .fontSize(22)
              }

              ListItem() {
                Text('身份认证')
                  .fontColor('#FF835605')
                  .fontSize(CommonConstants.S_FONT_SIZE)
                  .fontWeight(FontWeight.Bold)
                  .onClick(() => {
                    RouterMange.pushPathByName('AuthenticationPage', null)
                  })
              }
              .backgroundColor('#FFF5E377')
              .width(CommonConstants.BREAK_POINT_SM)
              .height(32)
            }
            .width('50%')
            .height(64)

            Row() {
              Text('签到')
                .fontColor('#FFFFFF')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .padding(CommonConstants.MAIN_PADDING / 3)
            }
            .backgroundColor('#FFA07A')
            .width(CommonConstants.BREAK_POINT_SM)
            .height(40)
            .justifyContent(FlexAlign.End)
          }
          .width(CommonConstants.COLUMN_WIDTH)
          .height(64)
        }

        ListItem() {
          Row() {
            Row() {
              Text('家人 0')
                .fontSize(15)
                .fontWeight(400)
            }
            .width('20%')
            .height(10)

            Row() {
              Text('车辆 0')
                .fontSize(15)
                .fontWeight(400)
            }
            .width('20%')
            .height(10)

            Row() {
              Text('更多 >')
                .fontSize(15)
                .fontWeight(400)
            }
            .width('20%')
            .height(10)
          }
          .width(CommonConstants.COLUMN_WIDTH)
          .height(10)
        }

        ListItem() {
          Column({ space: 10 }) {
            Stack() {
              Column() {
                List() {
                  ListItem() {
                    Row() {
                      Row() {
                        Text('我的权益')
                          .fontSize(13)
                          .fontWeight(400)
                          .fontColor('#fffaa107')
                      }
                      .padding(6)
                      .backgroundColor('#ff05279b')

                      Row() {
                        Text('查看更多权益 >')
                          .fontSize(12)
                          .fontWeight(400)
                          .fontColor('fffaa107')
                      }
                      .width('80%')
                      .justifyContent(FlexAlign.End)
                    }
                  }
                  .width('100%')
                  .height(25)

                  ListItem() {
                    MajorList({ majorList: this.majorList })
                  }
                }

              }
              .width(CommonConstants.COLUMN_WIDTH)
              .height('100%')
              .backgroundColor('#FFEFD5')
              .alignItems(HorizontalAlign.Start)
            }
            .borderRadius(CommonConstants.BORDER_RADIUS)
            .width(CommonConstants.COLUMN_WIDTH)
            .height('45%')

            Stack() {
              Column() {
                List() {
                  ListItem() {
                    Text('我的保单')
                      .fontSize(14)
                      .fontWeight(FontWeight.Bold)
                  }

                  ListItem() {
                    Row({ space: '30%' }) {
                      Row() {
                        Text('0份')
                          .fontSize(12)
                          .fontWeight(400)
                      }
                      .width('30%')
                      .height('40%')
                      .justifyContent(FlexAlign.Center)

                      Row() {
                        Text('0份')
                          .fontSize(12)
                          .fontWeight(400)
                      }
                      .width('30%')
                      .height('40%')
                      .justifyContent(FlexAlign.Center)

                      Row() {
                        Text('0份')
                          .fontSize(12)
                          .fontWeight(400)
                      }
                      .width('30%')
                      .height('40%')
                      .justifyContent(FlexAlign.Center)
                    }
                    .justifyContent(FlexAlign.Center)
                  }

                  ListItem() {
                    Row({ space: '30%' }) {
                      Row() {
                        Text('保障中 >')
                          .fontSize(12)
                          .fontWeight(400)
                      }
                      .width('30%')
                      .height('40%')
                      .justifyContent(FlexAlign.Center)

                      Row() {
                        Text('待生效 >')
                          .fontSize(12)
                          .fontWeight(400)
                      }
                      .width('30%')
                      .height('40%')
                      .justifyContent(FlexAlign.Center)

                      Row() {
                        Text('待处理 >')
                          .fontSize(12)
                          .fontWeight(400)
                      }
                      .width('30%')
                      .height('40%')
                      .justifyContent(FlexAlign.Center)
                    }
                    .justifyContent(FlexAlign.Center)
                  }
                }
              }
              .width(CommonConstants.COLUMN_WIDTH)
              .height('100%')
              .padding(8)
              .alignItems(HorizontalAlign.Start)
              .backgroundColor('#FAFAD2')
            }
            .width(CommonConstants.COLUMN_WIDTH)
            .height('45%')
          }
          .borderRadius(10)
          .width(CommonConstants.COLUMN_WIDTH)
          .height('30%')
        }

        ListItem() {
          Column({ space: CommonConstants.MAIN_PADDING * 2 }) {
            Text('常用功能').fontWeight(CommonConstants.BOLD_TEXT_WEIGHT)
            FunctionGrid().height('180vp')

          }.alignItems(HorizontalAlign.Start)
        }
      }
      .height(CommonConstants.COLUMN_HEIGHT)
      .scrollBar(BarState.Off)
      .padding({
        left: CommonConstants.MAIN_PADDING,
        right: CommonConstants.MAIN_PADDING
      })
    }
    .padding({
      top: CommonConstants.MAIN_PADDING + this.topHeight
    })
    .width(CommonConstants.COLUMN_WIDTH)
    .height(CommonConstants.COLUMN_HEIGHT)
    .backgroundColor(Color.White)
  }
}
