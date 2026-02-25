import { LocalDataManager } from '../../common/utils/LocalDataManager';
import { CommodityList } from '../../common/components/CommodityList';
import { Commodity } from '../../common/viewmodel/CommodityModel';
import { StyleConstants } from '../../common/constants/StyleConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';
import { includesIgnoreCase } from '../../common/utils/Utils';

@Builder
export function SearchPageBuilder() {
  SearchPage();
}

const history: string[] = ['PXX40 Pro', 'XXXXBook 13', 'XX20e'];

@Preview
@Component
export struct SearchPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @Consume('pageInfo') pageInfos: NavPathStack;
  @State searchContent: string = '';
  data: Commodity[] = [];
  @Provide('commodityList') commodityList: Commodity[] = [];
  @State showSearchResult: boolean = false;
  @State needUpdate: boolean = false;
  private localDataManger: LocalDataManager = LocalDataManager.instance();

  aboutToAppear() {
    this.data = this.localDataManger.queryCommodityList();
  }

  build() {
    NavDestination() {
      Column({ space: 10 }) {
        Flex({ justifyContent: FlexAlign.SpaceBetween, direction: FlexDirection.Row }) {
          Image($r('app.media.icon_back'))
            .width(24)
            .height(24)
            .onClick(() => this.pageInfos.pop());
          TextInput({ text: this.searchContent })
            .width(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_SM ? '68%' : '80%')
            .onChange((val: string) => {
              this.searchContent = val;
            });
          Button('搜索')
            .type(ButtonType.Capsule)
            .onClick(() => {
              this.commodityList = [];
              this.onSearch();
            });
        }
        .margin({ top: 16 });

        Flex({ justifyContent: FlexAlign.SpaceBetween, direction: FlexDirection.Row }) {
          Text('历史搜索');
          Image($r('app.media.icon_trash'))
            .width(24)
            .height(24);
        };

        Row() {
          ForEach(history, (item: string) => {
            Text(item)
              .fontSize(12)
              .padding(8)
              .borderRadius(10)
              .borderColor('#bfbfbf')
              .margin({ right: 5 })
              .borderWidth(1)
              .onClick(() => {
                this.searchContent = item;
              });
          });
        }
        .alignSelf(ItemAlign.Start);

        if (this.commodityList.length > 0) {
          CommodityList({
            commodityList: this.commodityList,
            column: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? StyleConstants.DISPLAY_FOUR :
              (this.currentBreakpoint === BreakpointConstants.BREAKPOINT_MD ?
                StyleConstants.DISPLAY_THREE : StyleConstants.DISPLAY_TWO) // lg:4列  md:3列  sm: 2列
          });
        }

      }
      .height('100%')
      .margin({ left: $r('app.float.vp_twelve'), right: $r('app.float.vp_twelve') });
    }
    .hideTitleBar(true)
    .padding({ top: AppStorage.get<string>('topAvoid') || 0, bottom: AppStorage.get<string>('bottomAvoid') || 0 });
  }

  onSearch() {
    this.commodityList = this.data.filter((value: Commodity) => {
      return includesIgnoreCase(value.title, this.searchContent) ||
      includesIgnoreCase(value.description, this.searchContent);
    });
  }
}

