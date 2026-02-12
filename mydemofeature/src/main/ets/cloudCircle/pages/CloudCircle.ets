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

import ComponentUtils from '@ohos.arkui.UIContext';
import { CommonConstants } from '../../common/Index';
import { Constants } from '../constants/Constants';
import { ActivityComp } from '../components/Activity';
import { SquareComp } from '../components/Square';
import { QAndAComp } from '../components/QAndA';
import { ExperienceComp } from '../components/Experience';

@Component
export struct CloudCircle {
  @StorageLink('breakPoint') breakPoint: string = CommonConstants.BREAK_POINT_SM;
  @StorageProp('statusBarHeight') statusBarHeight: number = 0;
  tabList: string[] = ['广场', '问答', '经验', '活动'];
  @State currentIndex: number = 0; //内容区当前Index
  animationDuration: number = CommonConstants.ANIMATION_DURATION;
  @State underlineWidth: number = CommonConstants.TAB_LINE_WIDTH; // vp页签宽度
  @State indicatorMarginLeft: number = 0; // vp 当前页签距离左边margin
  private tabsWidth: number = 0;
  private componentUtils: ComponentUtils.ComponentUtils = this.getUIContext().getComponentUtils()
  uiContext: UIContext = this.getUIContext();

  private getTextInfo(index: number): Record<string, number> {
    let rectangle = this.componentUtils.getRectangleById(this.tabList[index])
    return { 'left': this.uiContext.px2vp(rectangle.windowOffset.x), 'width': this.uiContext.px2vp(rectangle.size.width) }
  }

  private getCurrentIndicatorInfo(index: number, event: TabsAnimationEvent): Record<string, number> {
    let nextIndex = index
    if (index > 0 && event.currentOffset > 0) {
      nextIndex--
    } else if (index < 3 && event.currentOffset < 0) {
      nextIndex++
    }
    let indexInfo = this.getTextInfo(index)
    let nextIndexInfo = this.getTextInfo(nextIndex)
    let swipeRatio = Math.abs(event.currentOffset / this.tabsWidth)
    let currentIndex = swipeRatio > 0.5 ? nextIndex : index // 页面滑动超过一半，tabBar切换到下一页。
    let currentLeft = indexInfo.left + (nextIndexInfo.left - indexInfo.left) * swipeRatio
    let currentWidth = indexInfo.width + (nextIndexInfo.width - indexInfo.width) * swipeRatio
    return { 'index': currentIndex, 'left': currentLeft, 'width': currentWidth }
  }

  private startAnimateTo(duration: number, leftMargin: number) {
    this.uiContext.animateTo({
      duration: duration, // 动画时长
      curve: Curve.Linear, // 动画曲线
      iterations: 1, // 播放次数
      playMode: PlayMode.Normal, // 动画模式
      onFinish: () => {
        console.info('play end')
      }
    }, () => {
      this.indicatorMarginLeft = leftMargin;
      if(this.breakPoint === CommonConstants.BREAK_POINT_LG) {
        this.indicatorMarginLeft -= CommonConstants.TAB_BAR_L_WIDTH;
      }
    })
  }

  private getCurrTextWidth(index: number): number {
    const width = this.uiContext.getMeasureUtils().measureText({
      textContent: this.tabList[index],
      fontSize: CommonConstants.FONT_SIZE_16,
      fontWeight: CommonConstants.FONT_WEIGHT_SEVEN
    })
    return this.uiContext.px2vp(width);
  }

  @Builder
  tabBuilder(index: number, name: string) {
    Column() {
      Text(name)
        .fontSize(this.currentIndex === index ? CommonConstants.FONT_SIZE_16 : CommonConstants.FONT_SIZE_12)
        .fontColor(CommonConstants.MAIN_COLOR)
        .fontWeight(this.currentIndex === index ? CommonConstants.FONT_WEIGHT_FIVE : CommonConstants.FONT_WEIGHT_FOUR)
        .id(name)
        .onAreaChange((oldValue: Area, newValue: Area) => {
          if (this.currentIndex === index && this.indicatorMarginLeft === 0) {
            if (newValue.position.x != undefined) {
              let positionX = Number.parseFloat(newValue.position.x.toString())
              let positionXOther = (this.getCurrTextWidth(index) - this.underlineWidth) / 2;
              this.indicatorMarginLeft = Number.isNaN(positionX) ? 0 : (positionX + positionXOther);
            }
          }
        })
    }.width(CommonConstants.FULL_WIDTH)
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Tabs({ barPosition: BarPosition.Start }) {
        TabContent() {
          SquareComp()
        }.tabBar(this.tabBuilder(0, '广场'))

        TabContent() {
          QAndAComp()
        }.tabBar(this.tabBuilder(1, '问答'))

        TabContent() {
          ExperienceComp()
        }.tabBar(this.tabBuilder(2, '经验'))

        TabContent() {
          ActivityComp()
        }.tabBar(this.tabBuilder(3, '活动'))

      }
      .onAreaChange((oldValue: Area, newValue: Area) => {
        let width = Number.parseFloat(newValue.width.toString())
        this.tabsWidth = Number.isNaN(width) ? 0 : width
      })
      .barWidth(CommonConstants.FULL_WIDTH)
      .barHeight(Constants.TAB_BAR_HEIGHT)
      .width(CommonConstants.FULL_WIDTH)
      .height(CommonConstants.FULL_HEIGHT)
      .animationDuration(this.animationDuration)
      .onChange((index: number) => {
        this.currentIndex = index // 监听索引index的变化，实现页签内容的切换。
      })
      .onAnimationStart((index: number, targetIndex: number, event: TabsAnimationEvent) => {
        // 切换动画开始时触发该回调。下划线跟着页面一起滑动，同时宽度渐变。
        this.currentIndex = targetIndex
        let targetIndexInfo = this.getTextInfo(targetIndex)
        let positionXOther = (this.getCurrTextWidth(index) - this.underlineWidth) / 2;
        this.startAnimateTo(this.animationDuration, targetIndexInfo.left + positionXOther)
      })
      .onAnimationEnd((index: number, event: TabsAnimationEvent) => {
        // 切换动画结束时触发该回调。下划线动画停止。
        this.currentIndex = index;
        let currentIndicatorInfo = this.getCurrentIndicatorInfo(index, event);
        let positionXOther = (this.getCurrTextWidth(index) - this.underlineWidth) / 2;
        this.startAnimateTo(this.animationDuration, currentIndicatorInfo.left + positionXOther)
      })
      .onGestureSwipe((index: number, event: TabsAnimationEvent) => {
        // 在页面跟手滑动过程中，逐帧触发该回调。
        let currentIndicatorInfo = this.getCurrentIndicatorInfo(index, event)
        this.currentIndex = currentIndicatorInfo.index;
        let positionXOther = (this.getCurrTextWidth(index) - this.underlineWidth) / 2;
        this.indicatorMarginLeft = currentIndicatorInfo.left + positionXOther;
        if(this.breakPoint === CommonConstants.BREAK_POINT_LG) {
          this.indicatorMarginLeft -= CommonConstants.TAB_BAR_L_WIDTH;
        }
      })

      Column()
        .height(CommonConstants.TAB_LINE_HEIGHT)
        .borderRadius(CommonConstants.TAB_LINE_HEIGHT / 2)
        .width(this.underlineWidth)
        .margin({ left: this.indicatorMarginLeft, top: Constants.TAB_BAR_HEIGHT - CommonConstants.TAB_LINE_HEIGHT })
        .backgroundColor(CommonConstants.MAIN_COLOR)
    }
    .padding({ top: this.statusBarHeight })
  }
}

