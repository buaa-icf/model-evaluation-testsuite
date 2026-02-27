import { ILocalData } from '../viewmodel/LocalDataModel';
import { StyleConstants } from '../constants/StyleConstants';
import { CommonDataSource } from '../utils/CommonDataSource';
import { Logger } from '../utils/Logger';

@Component
export struct LocalList {
  @Link localList: ILocalData[];
  @Prop column: number = 0;
  private onClickItem? = (commodity: ILocalData) => {
  };

  aboutToAppear(): void {
  }

  @Builder
  LocalListItem(info: ILocalData) {
    Column() {
      Image(info.advImg)
        .width('100%')
        .layoutWeight(1)
        .borderRadius($r('sys.float.corner_radius_level5'))
        .onError((message) => {
          Logger.info('image error ' + JSON.stringify(message));
        })
    }
    .padding('6vp')
    .width(StyleConstants.FULL_WIDTH)
    .height(info.height)
    .borderRadius($r('sys.float.popup_border_radius'))
  }

  build() {
    if (this.localList.length > 0) {
      WaterFlow() {
        LazyForEach(new CommonDataSource<ILocalData>(this.localList), (item: ILocalData) => {
          FlowItem() {
            this.LocalListItem(item)
          }
          .margin({ left: '6vp', right: '6vp' })
          .onClick(() => {
            if (this.onClickItem !== undefined) {
              this.onClickItem(item);
            }
          })
          .width('100%')
        }, (item: ILocalData) => JSON.stringify(item))
      }
      .columnsTemplate('1fr 1fr')
      .width('100%')
    }
  }
}