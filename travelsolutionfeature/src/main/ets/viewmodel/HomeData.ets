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

const HOME_HEAD_TEXT: Resource[] | String[] = [
  '地铁线路',
  '地铁日票',
  '刷脸乘车',
  '线路规划',
  '列车时刻'
];

const HOME_HEAD_IMAGE: Resource[] = [
  $r('app.media.line'),
  $r('app.media.subway_day_ticket'),
  $r('app.media.person_filled_viewfinder'),
  $r('app.media.route_plan'),
  $r('app.media.timer')
];

const SWIPER_IMAGE: Resource[] = [
  $r('app.media.ic_banner01'),
  $r('app.media.ic_banner02'),
];

const MIDDLE_SWIPER_IMAGE: Resource[] = [
  $r('app.media.ic_qianggou'),
  $r('app.media.ic_qianggou_01'),
  $r('app.media.ic_qianggou_02'),
  $r('app.media.ic_qianggou_03')
];

class ActivityTitleModel {
  title?: Resource | string
  desc?: Resource
  image?: Resource
}

const ACTIVITY_TITLE: ActivityTitleModel[] = [
  {
    title: '乘客超市',
    image: $r('app.media.shop')
  },
  {
    title: '地铁商城',
    image: $r('app.media.market')
  },
  {
    title: '停车场',
    image: $r('app.media.parking_lot')
  },
  {
    title: '优惠乘车',
    image: $r('app.media.driving')
  },
  {
    title: '外卖红包',
    image: $r('app.media.foods')
  },
];
const ADS_LIST: Resource[] = [
  $r('app.media.ic_saoma_01'),
  $r('app.media.ic_saoma_02'),
  $r('app.media.ic_saoma')
];

export { HOME_HEAD_TEXT,
  HOME_HEAD_IMAGE,
  SWIPER_IMAGE,
  ACTIVITY_TITLE,
  ActivityTitleModel,
  ADS_LIST,
  MIDDLE_SWIPER_IMAGE };