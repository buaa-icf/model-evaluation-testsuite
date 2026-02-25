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

import { CommonConstants } from '../constants/CommonConstants';

export class BreakPointUtil{
  private static instance: BreakPointUtil;

  public static getInstance(): BreakPointUtil {
    if (!BreakPointUtil.instance) {
      BreakPointUtil.instance = new BreakPointUtil();
    }
    return BreakPointUtil.instance;
  }

  getColumnsTemplate(breakPoint: string): string{
    if (breakPoint === CommonConstants.BREAK_POINT_SM) {
      return '1fr 1fr';
    }
    if (breakPoint === CommonConstants.BREAK_POINT_MD) {
      return '1fr 1fr 1fr';
    }
    if (breakPoint === CommonConstants.BREAK_POINT_LG) {
      return '1fr 1fr 1fr 1fr';
    }
    return '1fr 1fr';
  }

  getColumnsTemplate2(breakPoint: string): string{
    if (breakPoint === CommonConstants.BREAK_POINT_SM) {
      return '1fr';
    }
    if (breakPoint === CommonConstants.BREAK_POINT_MD) {
      return '1fr 1fr';
    }
    if (breakPoint === CommonConstants.BREAK_POINT_LG) {
      return '1fr 1fr 1fr';
    }
    return '1fr';
  }
}

