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

import { PageHeaderComp, CommonConstants, Logger, LazyDataSource } from '../../common/Index';
import picker from '@ohos.multimedia.cameraPicker';
import camera from '@ohos.multimedia.camera';
import { BusinessError } from '@ohos.base';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { dataSharePredicates } from '@kit.ArkData';

export interface IPicData {
  index: number,
  uri: string
}

@Component
export struct PostingPage {
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  uiContext: UIContext = this.getUIContext();
  context: Context = this.uiContext.getHostContext() as Context;
  @State albumData: LazyDataSource<IPicData> = new LazyDataSource(); // 相册数据
  @State checkedAlbumData: LazyDataSource<IPicData> = new LazyDataSource(); // 选中数据
  @State checkedUri: string[] = [];

  // 获取系统相册图片
  async initAlbumDataResource() {
    try {
      let phAccessHelper = photoAccessHelper.getPhotoAccessHelper(this.context);
      let photoPredicates: dataSharePredicates.DataSharePredicates = new dataSharePredicates.DataSharePredicates();
      // 按新增日期倒叙
      photoPredicates.orderByDesc(photoAccessHelper.PhotoKeys.DATE_ADDED);
      // 仅获取图片文件
      photoPredicates.equalTo(photoAccessHelper.PhotoKeys.PHOTO_TYPE, photoAccessHelper.PhotoType.IMAGE);
      let photoFetchOptions: photoAccessHelper.FetchOptions = {
        fetchColumns: [],
        predicates: photoPredicates
      };

      let photoFetchResult: photoAccessHelper.FetchResult<photoAccessHelper.PhotoAsset> =
        await phAccessHelper.getAssets(photoFetchOptions);
      if (photoFetchResult) {
        let photoAssets: Array<photoAccessHelper.PhotoAsset> = await photoFetchResult.getAllObjects();
        Logger.info('initDataResource successfully, size is : ' + photoAssets.length);
        for (let i = 0; i < photoAssets.length; i++) {
          this.albumData.addData(i, [{ index: i, uri: photoAssets[i].uri }]);
          Logger.info('initDataResource successfully, uri is : ' + photoAssets[i].uri);
        }
        photoFetchResult.close();
      }
    } catch (err) {
      Logger.error('initDataResource failed with err: ' + err)
    }
  }

  // 拉起系统相机
  async pullCamera() {
    try {
      let pickerProfile: picker.PickerProfile = {
        cameraPosition: camera.CameraPosition.CAMERA_POSITION_BACK
      };
      let pickerResult: picker.PickerResult = await picker.pick(this.context,
        [picker.PickerMediaType.PHOTO, picker.PickerMediaType.VIDEO], pickerProfile);
      Logger.info("the pick pickerResult is:" + JSON.stringify(pickerResult));
    } catch (error) {
      let err = error as BusinessError;
      Logger.error(`the pick call failed. error code: ${err.code}`);
    }
  }

  build() {
    NavDestination() {
      Column() {
        Stack({ alignContent: Alignment.End }) {
          PageHeaderComp({
            title: '发帖',
            backAction: () => {
              this.pageInfos.pop()
            }
          })
          Text('发帖')
            .fontSize(CommonConstants.FONT_SIZE_12)
            .fontColor(CommonConstants.WHITE_COLOR)
            .width(50)
            .height(24)
            .borderRadius(12)
            .textAlign(TextAlign.Center)
            .backgroundColor(CommonConstants.MAIN_COLOR)
            .margin({ right: CommonConstants.PADDING })
        }

        Column() {
          Scroll() {
            Column() {
              TextArea({
                placeholder: '请输入发帖内容'
              })
                .placeholderFont({ size: CommonConstants.FONT_SIZE_14 })
                .backgroundColor(CommonConstants.WHITE_COLOR)
                .height('80%')
                .barState(BarState.Off)
                .borderRadius(0)
              GridRow({
                breakpoints: { value: CommonConstants.BREAK_POINTS_VALUE, reference: BreakpointsReference.WindowSize },
                columns: {
                  sm: CommonConstants.COLUMN_SM,
                  md: CommonConstants.COLUMN_MD,
                  lg: CommonConstants.COLUMN_LG
                },
                gutter: 6
              }) {
                LazyForEach(this.checkedAlbumData, (item: IPicData) => {
                  GridCol({ span: CommonConstants.SPAN_ONE }) {
                    Stack({ alignContent: Alignment.TopEnd }) {
                      Image(item.uri)
                        .width(CommonConstants.FULL_WIDTH)
                        .aspectRatio(1)
                      Row() {
                        Image($r('app.media.close'))
                          .width(CommonConstants.ICON_SIZE_18)
                          .fillColor(Color.White)
                      }
                      .width(CommonConstants.ICON_SIZE_18)
                      .height(CommonConstants.ICON_SIZE_18)
                      .backgroundColor('#80000000')
                      .borderRadius({ bottomLeft: CommonConstants.FILLET / 2 })
                      .onClick(() => {
                        const arrayList: Array<IPicData> = this.checkedAlbumData.getDataList();
                        const index = arrayList.findIndex((item: IPicData) => item.uri === item.uri);
                        this.checkedAlbumData.deleteData(index);
                        this.checkedUri = this.checkedAlbumData.getDataList().map((item: IPicData) => item.uri);
                      })
                    }
                    .borderRadius(CommonConstants.FILLET / 2)
                    .clip(true)
                  }
                }, (item: IPicData) => `${JSON.stringify(item)}`)
              }
            }
          }
          .align(Alignment.Top)
          .scrollBar(BarState.Off)
          .width(CommonConstants.FULL_WIDTH)
          .height('50%')
          .backgroundColor(Color.White)

          Scroll() {
            GridRow({
              breakpoints: { value: CommonConstants.BREAK_POINTS_VALUE, reference: BreakpointsReference.WindowSize },
              columns: {
                sm: CommonConstants.COLUMN_SM,
                md: CommonConstants.COLUMN_MD,
                lg: CommonConstants.COLUMN_LG
              },
              gutter: 3
            }) {
              GridCol({ span: CommonConstants.SPAN_ONE }) {
                Column({ space: CommonConstants.PADDING / 2 }) {
                  Image($r('app.media.photo_camera'))
                    .width(CommonConstants.ICON_SIZE_24)
                    .fillColor(CommonConstants.WHITE_COLOR)
                  Text('相机')
                    .fontSize(CommonConstants.FONT_SIZE_14)
                    .fontColor(CommonConstants.WHITE_COLOR)
                }
                .backgroundColor('#ff4f3b3b')
                .width(CommonConstants.FULL_WIDTH)
                .justifyContent(FlexAlign.Center)
                .aspectRatio(1)
                .onClick(() => {
                  this.pullCamera();
                })
              }

              LazyForEach(this.albumData, (item: IPicData) => {
                GridCol({ span: CommonConstants.SPAN_ONE }) {
                  AlbumItemComp({
                    albumData: item,
                    checkedAlbumData: this.checkedAlbumData,
                    checkedUri: this.checkedUri
                  })
                }
              })
            }
          }
          .align(Alignment.Top)
          .scrollBar(BarState.Off)
          .width(CommonConstants.FULL_WIDTH)
          .height('50%')
          .padding({ top: CommonConstants.PADDING, bottom: CommonConstants.PADDING })
        }
        .layoutWeight(1)
      }
      .padding({ top: this.statusBarHeight })
    }
    .hideTitleBar(true)
    .backgroundColor(CommonConstants.MAIN_BACKGROUND_COLOR)
    .onShown(() => {
      this.initAlbumDataResource();
    })
  }
}

@Component
struct AlbumItemComp {
  @Prop albumData: IPicData;
  @State checked: boolean = false;
  @Link checkedAlbumData: LazyDataSource<IPicData>;
  @Link @Watch('changeCheckedUri') checkedUri: string[];

  changeCheckedUri() {
    this.checked = this.checkedUri.includes(this.albumData.uri);
  }

  build() {
    Stack({ alignContent: Alignment.TopEnd }) {
      Image(this.albumData.uri)
        .width(CommonConstants.FULL_WIDTH)
        .height(CommonConstants.FULL_WIDTH)
      Image(this.checked ? $r('app.media.check_circle') : $r('app.media.radio_button_unchecked'))
        .fillColor(this.checked ? CommonConstants.MAIN_COLOR : CommonConstants.WHITE_COLOR)
        .width(CommonConstants.ICON_SIZE_24)
        .margin({
          top: CommonConstants.PADDING / 2,
          right: CommonConstants.PADDING / 2
        })
        .onClick(() => {
          this.checked = !this.checked;
          if (this.checked) { // 选中
            this.checkedAlbumData.pushData(this.albumData);
          } else {
            const arrayList: Array<IPicData> = this.checkedAlbumData.getDataList();
            const index = arrayList.findIndex((item: IPicData) => item.uri === this.albumData.uri);
            this.checkedAlbumData.deleteData(index);
            this.checkedUri = this.checkedAlbumData.getDataList().map((item: IPicData) => item.uri);
          }
        })
    }
    .width(CommonConstants.FULL_WIDTH)
    .aspectRatio(1)
  }
}

