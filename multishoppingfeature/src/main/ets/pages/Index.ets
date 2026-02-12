/*
 * Copyright (c) 2024 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { StyleConstants } from '../common/constants/StyleConstants';
import { Order } from '../common/viewmodel/OrderModel';
import { BreakpointConstants } from '../common/constants/BreakpointConstants';
import { MainPage } from './MainPage';

@Entry
@Component
struct Index {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_SM;
  @Provide('pageInfo') pageInfos: NavPathStack = new NavPathStack();
  @Provide('cvsPathInfo') cvsPathInfo: NavPathStack = new NavPathStack();
  @Provide('orderList') orderList: Order[] = [];

  build() {
    Navigation(this.pageInfos) {
      MainPage();
    }
    .width(StyleConstants.FULL_WIDTH)
    .height(StyleConstants.FULL_HEIGHT)
    .mode(NavigationMode.Stack)
    .hideTitleBar(true);
  }
}