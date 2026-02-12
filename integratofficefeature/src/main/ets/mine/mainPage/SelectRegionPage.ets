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

import { BookPage } from './BookPage';
import I18n from '@ohos.i18n';
import { RegionRequestData } from '../common/RegionRequestData';
import { RegionData } from '../common/RegionData';
import { RegionDataGroups } from '../common/RegionDataGroups';
import display from '@ohos.display';
import { InformationPage } from './InformationPage';
import { PageSearch } from '../components/PageSearch';
import { data1, NavInfo } from '../common/DataSource';

@Preview
@Component
export struct SelectRegionPage {
  @Consume('pageInfos') pageInfos: NavPathStack;
  storage?: LocalStorage = this.getUIContext().getSharedLocalStorage();
  @State alphabetSelected: number = 0;
  @State showPopup: boolean = false;
  public countriesList: Array<Array<string>> = [];
  private indexList: Array<string> = [];
  @State countriesForShow: Array<Array<Array<string>>> = [];
  private indexUtil = I18n.getInstance();
  private scroller: Scroller = new Scroller();
  @LocalStorageLink('isPanelCenter') isPanelCenter: boolean = false;
  @LocalStorageLink('isFullPage') isFullPage: boolean = true;
  @LocalStorageLink('isLandScape') isLandScape?: boolean = false;
  private normalIndexValue: string[] = ['#', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N',
    'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'];
  private landScapeIndexValue: string[] = ['#', 'A', '·', 'G', '·', 'M', '·', 'S', '·', 'Z'];
  @State regionInfo: Array<RegionData> = [];
  @State regionDataGroupsList: Array<RegionDataGroups> = [];
  @State selectRegionPath: string = '';
  @State selectedRegion: string = '';
  @State selectState: boolean = true;
  @State topVp: number = 0;

  getData() {
    return JSON.parse(data1) as RegionRequestData;
  }

  private onClickPointIndex(indexList: string[], beforeWord: string, afterWord: string): number {
    for (let i = 1; i < indexList.length; i++) {
      if (indexList[i] > beforeWord && indexList[i] < afterWord) {
        return i;
      }
    }
    return 0;
  }

  private onSlideList(indexList: string[], target: string): number {
    for (let i = 1; i < indexList.length; i++) {
      if (indexList[i] > target && indexList[i] !== '·') {
        return i;
      }
    }
    return 0;
  }

  private searchIndex(indexList: string[], target: string): number {
    return indexList.indexOf(target);
  }

  private collationData(regionRequestData: RegionRequestData, isProvinceRegion: boolean) {
    let regionDatas = isProvinceRegion ? regionRequestData.lstRegionInfo[0] : regionRequestData.regionInfos;
    this.regionInfo = regionDatas;
    // todo 暂无数据处理
    this.indexList = [];
    this.regionDataGroupsList = [];
    this.regionInfo.forEach((value: RegionData) => {
      let index = this.indexUtil.getIndex(value.name);
      if (this.indexList.indexOf(index) === -1) {
        let regionDataGroups: RegionDataGroups = new RegionDataGroups();
        regionDataGroups.title = index;
        this.indexList.push(index);
        regionDataGroups.regionDataList.push(value);
        this.regionDataGroupsList.push(regionDataGroups);
      } else {
        this.regionDataGroupsList[this.indexList.indexOf(index)].regionDataList.push(value);
      }
    });
    this.selectState = true;
    if (!isProvinceRegion && this.selectedRegion) {
      this.selectRegionPath = this.selectRegionPath + this.selectedRegion + ' > ';
    }
  }

  aboutToAppear() {
    // todo aboutToAppear日志
    let regionData1 = this.getData();
    if (regionData1.lstRegionInfo.length === 0 || regionData1.lstRegionInfo[0].length === 0) {
      // todo 弹框+提示
      return;
    }
    this.collationData(regionData1, true);
  }

  @Builder
  PagesMap(name: string) {
    if (name === 'InformationPage') {
      InformationPage();
    }
  }

  @Builder
  itemHead(text: string) {
    ListItem() {
      Row() {
        Text(text)
          .fontSize($r('sys.float.ohos_id_text_size_sub_title3'))
          .fontWeight(FontWeight.Medium)
          .fontFamily($r('sys.string.ohos_id_text_font_family_medium'))
          .fontColor($r('sys.color.ohos_id_color_text_secondary'))
          .margin({ top: '98px', bottom: '28px' })
          .height('70px')
          .width('1148px');
      }
      .alignItems(VerticalAlign.Bottom)
      .justifyContent(FlexAlign.Start)
      .enabled(this.selectState)
      .height('196px')
      .width('1148px')
      .backgroundImageSize(ImageSize.Auto);
    };
  }

  build() {
    NavDestination() {
      Column() {
        PageSearch();
        Column() {
          Stack({ alignContent: Alignment.End }) {
            Column() {
              List({ scroller: this.scroller, space: 0, initialIndex: 0 }) {

                BookPage();

                ForEach(this.regionDataGroupsList, (regionDataGroups: RegionDataGroups, index) => {
                  ListItemGroup({ header: this.itemHead(regionDataGroups.title) }) {
                    ListItem() {
                      List() {
                        ForEach(regionDataGroups.regionDataList, (regionData: RegionData, index?: number) => {
                          ListItem({ style: ListItemStyle.CARD }) {
                            Column() {
                              Row() {
                                Image($r(regionData.icon))
                                  .width('140px')
                                  .height('140px')
                                  .margin({ right: '42px' });
                                Text(regionData.name)
                                  .fontSize($r('sys.float.ohos_id_text_size_body1'))
                                  .fontWeight(FontWeight.Medium)
                                  .fontFamily($r('sys.string.ohos_id_text_font_family_medium'))
                                  .fontColor($r('sys.color.ohos_id_color_text_primary'))
                                  .id('text_hwid_select_region_value_' + regionData.name)
                                  .margin({ top: '350px', bottom: '28px' });
                              }
                              .alignItems(VerticalAlign.Center)
                              .height('189px')
                              .width('1148px');

                              Divider()
                                .color(Color.Black)
                                .margin({ left: '161px', right: '56px' });
                            };

                          }
                          .enabled(this.selectState)
                          .align(Alignment.BottomStart)
                          .height('189px')
                          .width('1148px')
                          .margin({ bottom: '42px', right: '56px' })
                          .onClick(() => {
                            let params = new NavInfo(0, JSON.stringify(regionData));
                            this.pageInfos.pushPathByName('InformationPage', params);
                          });
                        });
                      };
                    }
                    .width('100%');
                  }
                  .layoutWeight(1)
                  .align(Alignment.Center)
                  .margin({
                    right: '56px',
                    left: '56px'
                  });
                });
              }
              .sticky(StickyStyle.Header)
              .onScrollIndex((start: number, end: number) => {
                let target = this.indexList[start];
                let indexList = this.isLandScape ? this.landScapeIndexValue : this.normalIndexValue;
                let index = this.searchIndex(indexList, target);
                this.alphabetSelected = index === -1 ? this.onSlideList(indexList, target) - 1 : index;
              })
              .width('100%')
              .scrollBar(BarState.Off);
            };

            Column() {
              AlphabetIndexer({
                arrayValue: this.isLandScape ? this.landScapeIndexValue : this.normalIndexValue,
                selected: 0
              })
                .height('100%')
                .usingPopup(false)
                .margin({ top: 60 })
                .selected(this.alphabetSelected)
                .onSelect((index: number) => {
                  if (index === 0) {
                    this.scroller.scrollToIndex(0);
                    return;
                  }
                  let pos = 0;
                  let useValue = this.isLandScape ? this.landScapeIndexValue : this.normalIndexValue;
                  let currentWord = useValue[index]; // 在右侧索引上的位置
                  if (currentWord === '·') { // 在右侧索引上的位置 刚号是点，则需要找右侧索引上一个字母
                    let beforeWord = useValue[index - 1]; // 这个是右侧索引点的上一个字母
                    let afterWord = useValue[index + 1];
                    pos = this.onClickPointIndex(this.indexList, beforeWord, afterWord);
                  } else {
                    pos = this.searchIndex(this.indexList, currentWord);
                  }
                  if (pos === -1) {
                    return;
                  }
                  this.scroller.scrollToIndex(pos);
                })
                .id('id_hwid_region_choose_alphabetIndexer')
                .onAreaChange((oldValue: Area, newValue: Area) => {
                  // 获取屏幕对象
                  let displayObj: display.Display = display.getDefaultDisplaySync();
                  // 获取屏幕高度
                  let displayHeight: number = displayObj.height / displayObj.densityPixels;
                });
            }
            .height('100%')
            .alignItems(HorizontalAlign.Center);
          };
        }
        .layoutWeight(1);
      }
      .width('100%')
      .onAreaChange((oldValue: Area, newValue: Area) => {
        // 获取屏幕对象
        let displayObj: display.Display = display.getDefaultDisplaySync();
        // 获取屏幕高度
        let displayHeight: number = displayObj.height / displayObj.densityPixels;
      });
    }
    .hideTitleBar(true);
  }
}