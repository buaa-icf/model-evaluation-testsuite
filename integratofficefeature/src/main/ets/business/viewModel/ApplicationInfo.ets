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

//应用info
class ApplicationInfo {
  id: number = 0;
  img?: Resource | undefined; //头像
  title?: string; //标题
  url?: string; //页面url
  bgColor?: Color | string; //背景颜色
}

//应用info列表数据
const applicationInfoList: ApplicationInfo[] = [
  {
    id: 1,
    img: $r('app.media.application_icon1'),
    title: '视频会议',
    url: '',
    bgColor: '#409eff' //蓝色
  },
  {
    id: 2,
    img: $r('app.media.application_icon2'),
    title: '云笔记',
    url: '',
    bgColor: '#67c23a'
  },
  {
    id: 3,
    img: $r('app.media.application_icon3'),
    title: '直播',
    url: '',
    bgColor: '#909399'
  },
  {
    id: 4,
    img: $r('app.media.application_icon4'),
    title: '投票',
    url: '',
    bgColor: '#e6a23c'
  },
  {
    id: 5,
    img: $r('app.media.application_icon5'),
    title: 'IHR轻应用',
    url: '',
    bgColor: '#f56c6c'
  },
  {
    id: 6,
    img: $r('app.media.application_icon6'),
    title: '会议空间',
    url: '',
    bgColor: '#409eff'
  },
  {
    id: 7,
    img: $r('app.media.application_icon7'),
    title: '智能考勤机',
    url: '',
    bgColor: '#e6a23c'
  },
  {
    id: 9,
    img: $r('app.media.application_icon8'),
    title: '会议室预定',
    url: '',
    bgColor: '#f56c6c'
  },

];

export { ApplicationInfo, applicationInfoList };