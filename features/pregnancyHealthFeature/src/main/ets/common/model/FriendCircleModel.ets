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

interface FriendCircleData {
  topic?: string
  contentText: string
  img: ResourceStr
  userName: ResourceStr
  headPortrait: ResourceStr
  commentNum: number
  collectNUm: number
  isCollect?: boolean
  group?: string
  time: string
  isCollection?: boolean
  collectNum?: number
}

@Observed
export class FriendCircleObj {
  topic?: string
  contentText: string
  img: ResourceStr
  userName: ResourceStr
  headPortrait: ResourceStr
  commentNum: number
  collectNUm: number
  isCollect?: boolean = false;
  group?: string
  time: string
  isCollection?: boolean
  collectNum?: number

  constructor(obj: FriendCircleData) {
    this.topic = obj.topic;
    this.contentText = obj.contentText;
    this.img = obj.img;
    this.userName = obj.userName;
    this.headPortrait = obj.headPortrait;
    this.commentNum = obj.commentNum;
    this.collectNUm = obj.collectNUm;
    this.isCollect = obj.isCollect;
    this.group = obj.group;
    this.time = obj.time;
    this.isCollection = obj.isCollection;
    this.collectNum = obj.collectNum;
  }
}

export const FriendCircleList: FriendCircleObj[] = [
  new FriendCircleObj({
    topic: '姨妈推迟症状',
    contentText: '姨妈推迟几天了，最近工作好焦虑，好忙，都长了好多白头发了。姨妈来了很烦，不来也很烦，啊啊啊啊啊啊啊啊',
    img: $r('app.media.ic_product01'),
    userName: '在云端',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 125,
    collectNUm: 584,
    group: '爱情碎碎念',
    time: '2024-01-01',
    collectNum: 12
  }),
  new FriendCircleObj({
    topic: '',
    contentText: '运动打卡第5天，\n跳绳5天，虽然只掉了两斤，但是腿部肌肉明显变紧了很多，虽然大腿肉还很多，但是再接再厉\n加油~加油~加油~',
    img: $r('app.media.ic_product04'),
    userName: '清晨的诗篇',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 111,
    collectNUm: 22,
    isCollect: true,
    group: '健身塑性馆',
    time: '2024-04-02',
    isCollection: true,
    collectNum: 45
  }),
  new FriendCircleObj({
    topic: '姨妈推迟怎么办',
    contentText: '怎么办呀！！！！！！！！！！姨妈又推迟了，感觉自己身体越来越差了，啊啊啊啊啊啊啊啊！！！！！感觉胸口也涨涨的，啥时候去医院做个体检吧，哎~~~~',
    img: $r('app.media.ic_product02'),
    userName: '阿拉黑',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 125,
    collectNUm: 584,
    group: '爱情碎碎念',
    time: '2024-02-06',
    collectNum: 36
  }),
  new FriendCircleObj({
    topic: '如何健康吃不胖',
    contentText: '又变胖了，哎，每天正常的吃饭，也会胖，BMI已经23了，也没时间运动，上班一坐就是一天，咋个办呦，姐妹们有啥好的轻松、省时，不废劲的减肥方式不',
    img: $r('app.media.ic_product03'),
    userName: '山那边',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 21,
    collectNUm: 675,
    group: '健身塑性馆',
    time: '2024-01-03',
    collectNum: 48
  }),
  new FriendCircleObj({
    topic: '健康减肥',
    contentText: '如何健康快速瘦出迷人小腹，\n1、20次仰卧起坐  一组\n2、20次俄罗斯转体  一组\n3、卷腹20次  一组\n4、跳绳5分钟休息一分钟  5组\ntips：各位姐妹们注意了，运动前请进行适当的热身，以避免受伤。此外，坚持运动并结合健康的饮食习惯，才能有效地减少腹部脂肪并塑造腹肌，希望各位姐妹们都能减肥成功~',
    img: $r('app.media.ic_product02'),
    userName: '梦溪',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 456,
    collectNUm: 333,
    isCollect: true,
    group: '健身塑性馆',
    time: '2024-05-26',
    isCollection: true,
    collectNum: 100
  }),
  new FriendCircleObj({
    topic: '是否怀孕',
    contentText: '姨妈已经推迟5天了，今天用试纸测了一下，感觉是中了，真好，我和我老公备孕也快一年了，终于怀上了，明天再去医院检查一下，耶耶',
    img: $r('app.media.ic_product04'),
    userName: '星尘梦境',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 879,
    collectNUm: 433,
    group: '备孕讨论区',
    time: '2024-04-16'
  }),
  new FriendCircleObj({
    topic: '健康减肥',
    contentText: '今日份减肥餐，看着还是很可口的，就是吃起来就和老牛吃草一样的感觉，减肥星人的痛，什么时候能够吃肉自由。想吃蒸羊羔、蒸熊掌、蒸鹿尾儿、烧花鸭、烧雏鸡、烧子鹅、卤猪、卤鸭、酱鸡、腊肉、松花小肚儿、晾肉、香肠儿、什锦苏盘、清蒸八宝猪、江米酿鸭子、罐儿野鸡、熏鸡白肚儿、罐儿鹌鹑、卤什件儿、卤子鹅、山鸡、兔脯、银鱼、清蒸哈什蚂、烩鸭丝、烩鸭腰、烩鸭条、清拌鸭丝',
    img: $r('app.media.food'),
    userName: '梦境的天空',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 232,
    collectNUm: 657,
    group: '健身塑性馆',
    time: '2024-04-15',
    isCollection: true,
    collectNum: 245
  }),
  new FriendCircleObj({
    topic: '姨妈推迟怎么办',
    contentText: '姨妈推迟了，哎，不想中招呀，',
    img: $r('app.media.ic_product01'),
    userName: '星希',
    headPortrait: $r('app.media.ic_person'),
    commentNum: 343,
    collectNUm: 324,
    group: '经期讨论区',
    time: '2024-06-11',
    collectNum: 120
  })
]


export interface GroupData{
  image: ResourceStr
  title: string
}

export const GroupList: GroupData[] = [
  {
    image: $r('app.media.all_circles'),
    title: '全部圈子'
  },
  {
    image: $r('app.media.gym'),
    title: '健身馆'
  },
  {
    image: $r('app.media.menstrual_period'),
    title: '经期区'
  },
  {
    image: $r('app.media.gynaecology'),
    title: '妇科区'
  },
  {
    image: $r('app.media.health_center'),
    title: '健康馆'
  },
  {
    image: $r('app.media.dressing'),
    title: '穿衣社'
  },
  {
    image: $r('app.media.ic_product02'),
    title: '好物圈'
  },
  {
    image: $r('app.media.ic_product03'),
    title: '闺蜜日常'
  }
];