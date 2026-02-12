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

interface MessageDataInterface {
  name: Resource;
  msg: ResourceStr;
  isReceive: boolean;
  type?: number;
};

const messageData1: MessageDataInterface[] = [
  { name: $r('app.string.hwOfficial'), msg: $r('app.string.hw_official_message1'), isReceive: true },
  { name: $r('app.string.hwOfficial'), msg: $r('app.string.hw_official_message2'), isReceive: true }
];
const messageData2: MessageDataInterface[] = [
  { name: $r('app.string.customerService'), msg: $r('app.string.customer_server_msg1'), isReceive: true },
  { name: $r('app.string.customerService'), msg: $r('app.string.customer_server_msg2'), isReceive: false },
  { name: $r('app.string.customerService'), msg: $r('app.string.customer_server_msg3'), isReceive: true }
];


interface ConversationDataInterface {
  name: Resource;
  msg: Resource;
  time: ResourceStr;
  icon: Resource;
};

const conversationListData: ConversationDataInterface[] = [
  {
    name: $r('app.string.hwOfficial'),
    msg: $r('app.string.blankStr'),
    time: '13:55',
    icon: $r('app.media.ic_shop_logo')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: '12:00',
    icon: $r('app.media.avatar11')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: '08:00',
    icon: $r('app.media.avatar4')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: $r('app.string.yesterday'),
    icon: $r('app.media.avatar5')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: $r('app.string.yesterday'),
    icon: $r('app.media.avatar6')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: $r('app.string.yesterday'),
    icon: $r('app.media.avatar8')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: $r('app.string.yesterday'),
    icon: $r('app.media.avatar9')
  },
  {
    name: $r('app.string.customerService'),
    msg: $r('app.string.okay'),
    time: $r('app.string.yesterday'),
    icon: $r('app.media.avatar10')
  },
];


export { ConversationDataInterface,
  conversationListData as ConversationListData,
  MessageDataInterface,
  messageData1 as MessageData1,
  messageData2 as MessageData2 };