/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */



import { BreakpointConstants } from '../common/constants/BreakpointConstants';
import { BreakpointSystem } from '../common/utils/BreakpointSystem';
import { Logger } from '../common/utils/Logger';
import { StyleConstants } from '../common/constants/StyleConstants';
import { Home } from '../home/components/Home';
import { Notice } from '../home/components/Notice';
import { AboutApp } from '../personal/components/AboutApp';
import { ChangePhone } from '../personal/components/ChangePhone';
import { ChangePsd } from '../personal/components/ChangePsd';
import { MyCardCase } from '../personal/components/MyCardCase';
import { Personal } from '../personal/components/Personal';
import { PersonCenter } from '../personal/components/PersonCenter';
import { PrivacyDataInventory } from '../personal/components/PrivacyDataInventory';
import { PrivacyPolicy } from '../personal/components/PrivacyPolicy';
import { ThirdPartSharing } from '../personal/components/ThirdPartSharing';
import { TransactionRecord } from '../personal/components/TransactionRecord';
import { TravelRecord } from '../personal/components/TravelRecord';
import { UserAgreements } from '../personal/components/UserAgreements';
import { BUTTON_INFO, ButtonInfoModel } from '../viewmodel/MainPageData';
import { Reservation } from './Reservation';
import { AppointmentHistory } from './AppointmentHistory';
import { AppSettingPage } from './AppSettingPage';
import DrivingPage from './DrivingPage';
import { HuaweiMap } from '../travel/components/MapPage';
import { RouterPlan } from '../travel/components/RouterPlan';
import { LoginPage } from '../account/components/LoginPage';
import { VerifyPage } from '../account/components/VerifyPage';
import window from '@ohos.window';

const ARC_MARGIN_TOP: number = -44;

@Entry
@Component
struct MainPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @StorageLink('IndexPage') currentPageIndex: number = 0;
  @Provide('pageStack') pageStack: NavPathStack = new NavPathStack();
  private breakpointSystem = new BreakpointSystem();

  aboutToAppear() {
    this.breakpointSystem.register(this.getUIContext());
    window.getLastWindow(this.getUIContext().getHostContext(), (err, mWindow) => {
      if (err.code !== 0) {
        Logger.error('get main window error');
        return;
      }
      if (mWindow) {
        mWindow.setWindowSystemBarProperties({ statusBarContentColor: '#FFFFFF' });
      }
    });
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }

  @Builder
  buildTab(button: ButtonInfoModel, tabIndex: number) {
    Column({ space: '6vp' }) {
      if (tabIndex === 1) {
        Image($r('app.media.code'))
          .size({ width: 64, height: 64 })
          .interpolation(ImageInterpolation.High)
          .borderRadius(32)
          .margin({ top: ARC_MARGIN_TOP })
      } else {
        Image(this.currentPageIndex === tabIndex ? button.selectImg : button.img)
          .objectFit(ImageFit.Contain)
          .width('24vp')
          .height('24vp')
          .margin({ top: 2 })
        Text(button.title)
          .fontColor(this.currentPageIndex === tabIndex ? Color.Blue : Color.Black)
          .opacity(this.currentPageIndex === tabIndex ? 1 : 0.6)
          .fontWeight(500)
          .textAlign(TextAlign.Center)
          .fontSize($r('app.float.micro_font_size'))
      }
    }
    .width('33%')
    .height(StyleConstants.FULL_HEIGHT)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.currentPageIndex = tabIndex;
    })
  }

  build() {
    Navigation(this.pageStack) {
      Column() {
        Stack({ alignContent: Alignment.BottomStart }) {
          Tabs({
            barPosition: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? BarPosition.Start :
              BarPosition.End,
            index: this.currentPageIndex
          }) {
            TabContent() {
              Home({})
            }

            TabContent() {
              DrivingPage()
            }

            TabContent() {
              Personal()
            }
          }
          .barBackgroundColor(Color.White)
          .barWidth(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
            $r('app.float.bar_width') : StyleConstants.FULL_WIDTH)
          .barHeight(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
            '60%' : '80vp')
          .vertical(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG)
          .scrollable(false)
          .animationDuration(0)
          .onChange((index: number) => {
            this.currentPageIndex = index;
          })

          // 页签
          Row() {
            Scroll() {
              Row() {
                ForEach(BUTTON_INFO, (item: ButtonInfoModel, index: number) => {
                  this.buildTab(item, index)
                })
              }
              .justifyContent(FlexAlign.SpaceBetween)
              .alignItems(VerticalAlign.Center)
            }
            .scrollable(ScrollDirection.Horizontal)
            .scrollBar(BarState.Off)
            .width('100%')
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .alignItems(VerticalAlign.Center)
          .width('100%')
          .height('112vp')
        }
        .backgroundColor($r('app.color.page_background'))
      }
    }
    .hideTitleBar(true)
    .hideToolBar(true)
    .navDestination(this.pageMap)
    .id('MainNavigation')
  }

  @Builder
  pageMap(name: string) {
    if (name === 'MapPage') {
      HuaweiMap()
    } else if (name === 'MainPage') {
      MainPage()
    } else if (name === 'Reservation') {
      Reservation()
    } else if (name === 'AppointmentHistory') {
      AppointmentHistory()
    } else if (name === 'Notice') {
      Notice()
    } else if (name === 'TravelRecord') {
      TravelRecord()
    } else if (name === 'MyCardCase') {
      MyCardCase()
    } else if (name === 'TransactionRecord') {
      TransactionRecord()
    } else if (name === 'AppSettingPage') {
      AppSettingPage()
    } else if (name === 'PersonCenter') {
      PersonCenter()
    } else if (name === 'PrivacyDataInventory') {
      PrivacyDataInventory()
    } else if (name === 'PrivacyPolicy') {
      PrivacyPolicy()
    } else if (name === 'UserAgreements') {
      UserAgreements()
    } else if (name === 'ThirdPartSharing') {
      ThirdPartSharing()
    } else if (name === 'AboutApp') {
      AboutApp()
    } else if (name === 'LoginPage') {
      LoginPage()
    } else if (name === 'VerifyPage') {
      VerifyPage()
    } else if (name === 'ChangePhone') {
      ChangePhone()
    } else if (name === 'ChangePsd') {
      ChangePsd()
    } else if (name === 'RouterPlan') {
      RouterPlan()
    }
  }
}