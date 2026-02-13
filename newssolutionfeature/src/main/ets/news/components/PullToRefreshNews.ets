import { util } from '@kit.ArkTS';
import { PullToRefresh } from '@ohos/pulltorefresh/index';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';
import { CommonConstants } from '../../common/constants/CommonConstants';
import { BreakpointType } from '../../common/utils/BreakpointType';
import { ViewData } from '../../common/viewmodel/ViewData';
import { NewsDataSource } from '../../common/viewmodel/NewsDataSource';
import { window } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';

const NEWS_TITLE_MAX_LINES: number = 1;
const NEWS_TITLE_TEXT_FONT_WEIGHT: number = 500;
const NEWS_CONTENT_MAX_LINES: number = 2;
const NEWS_TIME_MAX_LINES: number = 1;
const NEWS_RESOLVE_SUCCESS: string = '刷新成功';
const NEWS_MOCK_DATA_COUNT: number = 8;
const MOCK_DATA_FILE_ONE_DIR: string = 'mockDataOne.json';
const MOCK_DATA_FILE_TWO_DIR: string = 'mockDataTwo.json';
const NEWS_REFRESH_TIME: number = 1000;
const swiperImage: Resource[] = [
  $r('app.media.ic_picture'),
  $r('app.media.ic_fengjing_01'),
  $r('app.media.ic_fengjing_02')
]

@Component
export struct PullToRefreshNews {
  @State newsData: NewsDataSource = new NewsDataSource();
  @State firstIndex: number = 0;
  @StorageLink('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_LG;
  private mockFlag: boolean = true;
  private scroller: Scroller = new Scroller();
  readonly ANIMATION_DURATION: number = 500;
  readonly SWITCH_BUTTON: number = 3;
  private step: number = 6
  private loop: number = Number.POSITIVE_INFINITY
  private fromStart: boolean = true
  @State marqueeText: string = '重要新闻：官方发布重要消息...重要新闻：官方发布重要消息...重要新闻：官方发布重要消息...'
  @State src: string = ''
  searchSwiper: string[] = ['科技强xx省', '两会', '文化强xx省', '党校学习']
  @Consume('pageStack') pageStack: NavPathStack;
  classify: string[] = ['头条', '体育', '时政', '经济', '文化', '民生', '社会']
  @State titleIndex: number = 0;

  aboutToAppear() {
    let windowClass: window.Window | undefined = undefined;
    try {

      window.getLastWindow(this.getUIContext().getHostContext(), (err: BusinessError, data) => {
        const errCode: number = err.code;
        if (errCode) {
          return;
        }
        windowClass = data;
        windowClass.on('keyboardHeightChange', (data) => {
          AppStorage.setOrCreate('keyboardHeight', data);
        });
        windowClass.setWindowLayoutFullScreen(true).then(() => {
        }).catch(() => {
        })
      });
    } catch (exception) {
    }

    let newsModelMockData: ViewData[] =
      getNews(this.getUIContext().getHostContext() as Context, MOCK_DATA_FILE_ONE_DIR);
    for (let j = CommonConstants.ZERO; j < NEWS_MOCK_DATA_COUNT; j++) {
      this.newsData.pushData(newsModelMockData[j]);
    }
  }

  @Builder
  Title() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Text('华为日报')
        .height(28)
        .width(88)
        .fontColor('#FFFFFF')
        .fontSize(20)
        .fontWeight(900)
        .margin({ left: 14, top: 48, bottom: 12 })

      Row() {
        Image($r('app.media.magnifyingglass'))
          .width(16)
          .height(16)
          .margin({ left: 14 })
        Text('搜索你想要的内容')
          .width(144)
          .height(22)
          .fontSize(14)
          .fontColor('rgba(0, 0, 0, 0.6)')
          .fontWeight(400)
          .fontFamily('鸿蒙黑体')
          .margin({ left: 12 })
      }
      .alignItems(VerticalAlign.Center)
      .borderRadius(24)
      .height(28)
      .layoutWeight(1)
      .backgroundColor(Color.White)
      .margin({
        left: 14,
        right: 16,
        top: 48,
        bottom: 12
      })

      Image($r('app.media.scan'))
        .height(24)
        .width(24)
        .margin({
          right: 18,
          top: 48,
          bottom: 12
        })
    }
    .backgroundColor('#E84026')
    .height(100)

    Column() {
      this.Classify()
      this.noticeTitle()
    }
    .width('100%')
  }

  @Builder
  Classify() {
    Flex({ justifyContent: FlexAlign.SpaceBetween }) {
      ForEach(this.classify, (item: string, index?: number) => {
        Column() {
          Text(item)
            .width(28)
            .height(20)
            .fontSize(14)
            .fontFamily('鸿蒙黑体')
            .fontWeight('bold')
            .lineHeight(20)
            .opacity(this.titleIndex === index ? 1 : 0.8)
            .fontColor(this.titleIndex === index ? Color.Red : Color.Black)
            .margin({ left: 16, bottom: 6, top: 8 })
            .onClick(() => {
              if (index !== undefined) {
                this.titleIndex = index;
              }
            })

          if (this.titleIndex === index) {
            Divider()
              .width(28)
              .strokeWidth(2)
              .color(Color.Red)
          }
        }
        .alignItems(HorizontalAlign.End)
      }, (item: string) => JSON.stringify(item))

      Row() {
        Image($r('app.media.ic_plus'))
          .width(16)
          .height(16)
          .margin(10)
      }
      .shadow(ShadowStyle.OUTER_DEFAULT_MD)
      .width(36)
      .height(36)
      .onClick(() => {
        this.pageStack.pushPathByName('AllClass', null)
      })
    }
    .backgroundColor('#F1F3F5')
    .width('100%')
    .height(36)
  }

  @Builder
  noticeTitle() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Text('●')
        .fontSize(6)
        .width('2%')
        .margin({ left: 28 })
      Marquee({
        start: true,
        step: this.step,
        loop: this.loop,
        fromStart: this.fromStart,
        src: this.marqueeText + this.src
      })
        .width('90%')
        .fontSize(16)
        .fontWeight(500)
        .fontColor('rgba(0, 0, 0, 0.9)')
        .margin({ left: 16, right: 16 })
    }
    .width('100%')
    .margin({
      top: 16,
      bottom: 12
    })
    .height(20)
  }

  @Builder
  CustomSwiper() {
    Swiper() {
      ForEach(swiperImage, (item: string) => {
        Image(item)
          .aspectRatio(2.25)
          .borderRadius('8px')
          .backgroundColor(Color.White)
      }, (item: string) => JSON.stringify(item))
    }
    .margin({ right: 16, left: 16, top: 4 })
  }

  @Builder
  FastNews() {
    Flex({ direction: FlexDirection.Row, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Start }) {
      Text('快讯')
        .height(20)
        .width(32)
        .fontColor(Color.Red)
        .fontFamily('鸿蒙黑体')
        .fontSize(16)
        .margin({ left: 16 })

      Swiper() {
        ForEach(this.searchSwiper, (item: string) => {
          Column() {
            Text(item)
              .height(20)
              .fontSize(14)
              .fontColor(Color.Black)
              .margin({ bottom: 14, top: 14, left: 16 })
          }
          .alignItems(HorizontalAlign.Center)
          .justifyContent(FlexAlign.Center)
        }, (item: string) => JSON.stringify(item))
      }
      .autoPlay(true)
      .loop(true)
      .vertical(true)
      .indicator(false)
    }
    .height(48)
    .margin({
      top: 16,
      right: 16,
      left: 16
    })
    .backgroundColor('#F1F3F5')
    .borderRadius(8)
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column }) {
        this.Title()
        PullToRefresh({
          data: $newsData,
          scroller: this.scroller,
          customList: () => {
            this.getListView();
          },
          onRefresh: () => {
            return new Promise<string>((resolve) => {
              setTimeout(() => {
                this.newsData.clear();
                let newsModelMockData: ViewData[] = [];
                if (this.mockFlag) {
                  newsModelMockData = getNews(this.getUIContext().getHostContext() as Context, MOCK_DATA_FILE_TWO_DIR);
                } else {
                  newsModelMockData = getNews(this.getUIContext().getHostContext() as Context, MOCK_DATA_FILE_ONE_DIR);
                }
                this.mockFlag = !this.mockFlag;
                for (let j = CommonConstants.ZERO; j < NEWS_MOCK_DATA_COUNT; j++) {
                  this.newsData.pushData(newsModelMockData[j]);
                }
                resolve(NEWS_RESOLVE_SUCCESS);
              }, NEWS_REFRESH_TIME);
            });
          },
          onLoadMore: () => {
            return new Promise<string>((resolve) => {
              setTimeout(() => {
                let newsModelMockData: ViewData[] =
                  getNews(this.getUIContext().getHostContext() as Context, MOCK_DATA_FILE_ONE_DIR);
                for (let j = CommonConstants.ZERO; j < NEWS_MOCK_DATA_COUNT; j++) {
                  this.newsData.pushData(newsModelMockData[j]);
                }
                resolve(NEWS_RESOLVE_SUCCESS);
              }, NEWS_REFRESH_TIME);
            });
          },
          customLoad: null,
          customRefresh: null,
        })// 设置下拉高度
          .height(1)
          .flexGrow(1)
          .flexShrink(1)
          .flexBasis(1)
      }
      .height('100%')

    }
    .hideTitleBar(true)
  }

  @Builder
  private getListView() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      List({ space: CommonConstants.LIST_SPACE, scroller: this.scroller }) {
        this.CustomSwiper()
        this.FastNews()
        LazyForEach(this.newsData, (item: ViewData) => {
          ListItem() {
            newsItem({
              newsTitle: item.newsTitle,
              newsContent: item.newsContent,
              newsTime: item.newsTime,
              newsImage: item.newsImage
            })
              .onClick(() => {
                this.pageStack.pushPathByName('NewsContent', null)
              })
          }
          .backgroundColor($r('app.color.listViewColor'))
          .margin({
            left: new BreakpointType($r('app.float.page_col_padding_sm'), $r('app.float.page_col_padding_md'),
              $r('app.float.page_col_padding_lg')).getValue(this.currentBreakpoint),
            right: new BreakpointType($r('app.float.page_col_padding_sm'), $r('app.float.page_col_padding_md'),
              $r('app.float.page_col_padding_lg')).getValue(this.currentBreakpoint),
          })
          .borderRadius($r('app.integer.news_list_border_radius'))
        }, (item: ViewData, index?: number) => JSON.stringify(item) + index);
      }
      .onScrollIndex((first: number) => {
        this.firstIndex = first;
      })
      .width($r('app.string.news_List_width'))
      .backgroundColor(Color.White)
      .edgeEffect(EdgeEffect.None)

      Row() {
        Image($r('app.media.ic_public_backtotop'))
          .width($r('app.integer.back_top_img_size'))
          .height($r('app.integer.back_top_img_size'))
          .opacity($r('app.float.jump_button_opacity'))
      }
      .onClick(() => {
        if (this.firstIndex >= this.SWITCH_BUTTON) {
          this.scroller.scrollTo({
            xOffset: CommonConstants.ZERO,
            yOffset: CommonConstants.ZERO,
            animation: { duration: this.ANIMATION_DURATION, curve: Curve.LinearOutSlowIn }
          });
        }
      })
      .visibility(this.firstIndex >= this.SWITCH_BUTTON ? Visibility.Visible : Visibility.None)
      .justifyContent(FlexAlign.Center)
      .width($r('app.integer.back_top_img_background_size'))
      .height($r('app.integer.back_top_img_background_size'))
      .backgroundColor($r('app.color.tab_sel_color'))
      .borderRadius($r('app.integer.back_top_bag_radius'))
      .margin({
        right: new BreakpointType($r('app.float.page_col_padding_sm'), $r('app.float.page_col_padding_md'),
          $r('app.float.page_col_padding_lg')).getValue(this.currentBreakpoint),
        bottom: 70
      })
    }

    .height('100%')
    .margin({ bottom: '20vp' })
  }

  aboutToDisappear() {
    this.newsData.clear();
  }
}

@Component
struct newsItem {
  @StorageLink('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_LG;
  private newsTitle: string | Resource = '';
  private newsContent: string | Resource = '';
  private newsTime: string | Resource = '';
  private newsImage: string | Resource = '';

  build() {
    Column() {
      Row() {
        Column() {
          Row() {
            Image($r('app.media.news'))
              .width('45vp')
              .height('25vp')
              .objectFit(ImageFit.ScaleDown)
              .margin({ right: 8 })
            Text(this.newsTitle)
              .fontSize($r('app.integer.news_title_text_font_size'))
              .fontColor($r('app.color.news_title_fontColor'))
              .layoutWeight(CommonConstants.LAYOUT_WEIGHT)
              .maxLines(NEWS_TITLE_MAX_LINES)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
              .fontWeight(NEWS_TITLE_TEXT_FONT_WEIGHT)
          }
          .alignItems(VerticalAlign.Center)
          .height(20)
          .width($r('app.string.news_List_width'))
          .margin({ top: 10 })

          Row() {
            Text(this.newsContent)
              .fontSize($r('app.integer.news_content_font_size'))
              .lineHeight($r('app.integer.news_content_font_line_height'))
              .fontColor($r('app.color.news_content_fontColor'))
              .width($r('app.string.news_List_width'))
              .maxLines(NEWS_CONTENT_MAX_LINES)
              .margin({ top: 10 })
              .textOverflow({ overflow: TextOverflow.Ellipsis })
          }
          .alignItems(VerticalAlign.Top)

          Text(this.newsTime)
            .fontWeight(FontWeight.Regular)
            .fontSize(12)
            .fontColor('rgba(0, 0, 0, 0.6)')
            .height(16)
            .textAlign(TextAlign.Start)
            .maxLines(NEWS_TIME_MAX_LINES)
            .margin({
              top: 8,
              bottom: 15
            })
            .textOverflow({ overflow: TextOverflow.None })

        }
        .margin({ right: $r('app.string.news_column_margin') })
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(CommonConstants.LAYOUT_WEIGHT)

        if (this.newsImage !== '') {
          Image($rawfile(`${this.newsImage}`))
            .height(68)
            .width(110)
            .borderRadius(4)
            .margin({
              top: '15vp',
              bottom: 41
            })
        }
      }

      Divider()
        .backgroundColor(' #0000001A ')
        .vertical(false)
        .width($r('app.string.news_List_width'))
    }
    .height($r('app.string.news_item_height'))
  }
}

class JsonNewsList {
  public newsList: ViewData[] = [];
}

class JsonNewsData {
  private jsonFileDir: string = '';

  constructor(jsonFileDir: string) {
    this.jsonFileDir = jsonFileDir;
  }

  getNewsData(context: Context): Array<ViewData> {
    let value = context.resourceManager.getRawFileContentSync(this.jsonFileDir);
    let textDecoder = util.TextDecoder.create('utf-8', {
      ignoreBOM: true
    });
    let textDecoderResult = textDecoder.decodeToString(new Uint8Array(value.buffer));
    let jsonObj: JsonNewsList = JSON.parse(textDecoderResult) as JsonNewsList;
    let newsModelBuckets: ViewData[] = [];
    let newsModelObj = jsonObj.newsList;
    for (let i = CommonConstants.ZERO; i < newsModelObj.length; i++) {
      let contactTemp = new ViewData(newsModelObj[i].newsId, newsModelObj[i].newsTitle,
        newsModelObj[i].newsContent, newsModelObj[i].newsTime, newsModelObj[i].newsImage);
      newsModelBuckets.push(contactTemp);
    }
    return newsModelBuckets;
  }
}

function getNews(context: Context, mockFileDir: string): Array<ViewData> {
  let jsonObj: JsonNewsData = new JsonNewsData(mockFileDir);
  let newsModelMockData: ViewData[] = jsonObj.getNewsData(context);
  return newsModelMockData;
}
