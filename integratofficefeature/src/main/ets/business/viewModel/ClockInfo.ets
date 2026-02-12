/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

//考勤info
class ClockInfo {
  id: number = 0;
  img?: Resource | undefined; //头像
  title?: string; //标题
  url?: string; //页面url
  bgColor?: Color | string; //背景颜色
}

//考勤info
class ClockTimeInfo {
  currentDateTime: string; //时间
  currentHour: number; //时
  currentMinute: number; //分
  currentSecond: number; //秒

  constructor(currentDateTime: string, currentHour: number, currentMinute: number, currentSecond: number) {
    this.currentDateTime = currentDateTime;
    this.currentHour = currentHour;
    this.currentMinute = currentMinute;
    this.currentSecond = currentSecond;
  }
}

//应用info列表数据
const clockInfoList: ClockInfo[] = [
  {
    id: 1,
    img: $r('app.media.application_icon1'),
    title: '视频会议',
    url: '',
    bgColor: ''
  },
  {
    id: 2,
    img: $r('app.media.application_icon2'),
    title: '云笔记',
    url: '',
    bgColor: ''
  },
  {
    id: 3,
    img: $r('app.media.application_icon3'),
    title: '直播',
    url: '',
    bgColor: ''
  },
  {
    id: 4,
    img: $r('app.media.application_icon4'),
    title: '投票',
    url: '',
    bgColor: ''
  },
  {
    id: 5,
    img: $r('app.media.application_icon5'),
    title: 'IHR轻应用',
    url: '',
    bgColor: ''
  },
  {
    id: 6,
    img: $r('app.media.application_icon6'),
    title: '会议空间',
    url: '',
    bgColor: ''
  },
  {
    id: 7,
    img: $r('app.media.application_icon7'),
    title: '智能考勤机',
    url: '',
    bgColor: ''
  },
  {
    id: 8,
    img: $r('app.media.application_icon8'),
    title: '会议室预定',
    url: '',
    bgColor: ''
  },
];

export { ClockInfo, clockInfoList, ClockTimeInfo };