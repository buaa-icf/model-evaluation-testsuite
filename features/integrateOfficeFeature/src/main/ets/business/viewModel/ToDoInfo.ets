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

//待办info
class ToDoInfo {
  id: number = 0;
  img?: Resource | undefined; //图片
  title?: string; //标题
  detail?: string; //描述
  time?: string; //时间
}

//应用info列表数据
const toDoInfoList: ToDoInfo[] = [
  {
    id: 1,
    img: $r('app.media.mi_people'),
    title: '工具问卷调研1',
    detail: '工具问卷调研1详细内容',
    time: '06/11'
  },
  {
    id: 2,
    img: $r('app.media.mi_people'),
    title: '工具问卷调研2',
    detail: '工具问卷调研2详细内容',
    time: '06/11'
  },
  {
    id: 3,
    img: $r('app.media.mi_people'),
    title: '工具问卷调研3',
    detail: '工具问卷调研3详细内容',
    time: '06/11'
  },
  {
    id: 4,
    img: $r('app.media.mi_people'),
    title: '工具问卷调研4',
    detail: '工具问卷调研4详细内容',
    time: '06/11'
  },
  {
    id: 5,
    img: $r('app.media.mi_people'),
    title: '工具问卷调研5',
    detail: '工具问卷调研5详细内容',
    time: '06/11'
  },
  {
    id: 6,
    img: $r('app.media.mi_people'),
    title: '工具问卷调研6',
    detail: '工具问卷调研6详细内容',
    time: '06/11'
  },
];

export { ToDoInfo, toDoInfoList };