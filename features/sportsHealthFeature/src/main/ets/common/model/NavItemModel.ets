/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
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

export interface NavItem {
  icon: Resource;
  iconSelected: Resource;
  text: Resource;
  id: number;
}

export enum TabId {
  HOME,
  BODY_LEVEL,
  HEALTHY_FOOT,
  ACHIEVEMENT,
  MINE
}

export const NAV_LIST: NavItem[] = [
  {
    icon: $r('app.media.ic_tabs_home_normal'),
    iconSelected: $r('app.media.ic_tabs_home_sel'),
    text: $r('app.string.tab_home'),
    id: TabId.HOME
  },
  {
    icon: $r('app.media.ic_tabs_home_normal'),
    iconSelected: $r('app.media.run_selected'),
    text: $r('app.string.tab_achievement'),
    id: TabId.BODY_LEVEL
  },
  {
    icon: $r('app.media.find_selected_not'),
    iconSelected: $r('app.media.find_selected'),
    text: $r('app.string.tab_find'),
    id: TabId.HEALTHY_FOOT
  },
  {
    icon: $r('app.media.shop_selected_not'),
    iconSelected: $r('app.media.shop_selected'),
    text: $r('app.string.tab_foot'),
    id: TabId.ACHIEVEMENT
  },
  {
    icon: $r('app.media.mine_selected_not'),
    iconSelected: $r('app.media.ic_tabs_home_sel'),
    text: $r('app.string.tab_mine'),
    id: TabId.MINE
  }
];