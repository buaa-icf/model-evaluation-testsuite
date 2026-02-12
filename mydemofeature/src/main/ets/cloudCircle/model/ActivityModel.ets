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

export interface ActivityData {
  bannerIamge: ResourceStr
  title: string
  prize: string
  endDay: number
}

export const ActivityList: ActivityData[] = [
  {
    bannerIamge: $r('app.media.banner01'),
    title: '发帖福利来袭、点赞有利！每日万分大奖等你领',
    prize: '黄金项链、大牌口红、空气炸锅、超市购物卡',
    endDay: 360
  },
  {
    bannerIamge: $r('app.media.banner02'),
    title: '抢首楼评论，赢千元大奖',
    prize: '千元购物卡、婴儿安全座椅、APP周边',
    endDay: 245
  },
  {
    bannerIamge: $r('app.media.banner03'),
    title: '全新推出购物模块，购物即可超大购物卷，先到先得',
    prize: '购物即送千元购物卷，上万家商户入驻，惊喜好礼等你来领',
    endDay: 20
  },
  {
    bannerIamge: $r('app.media.banner04'),
    title: '超大惊喜！超大惊喜！超大惊喜！超大惊喜！',
    prize: '千元购物卡、婴儿安全座椅、APP周边',
    endDay: 45
  },
  {
    bannerIamge: $r('app.media.banner05'),
    title: '超大惊喜！超大惊喜！超大惊喜！超大惊喜！',
    prize: '千元购物卡、婴儿安全座椅、APP周边',
    endDay: 30
  }
]
