/*
 *
 *  * Copyright (c) 2025 Huawei Device Co., Ltd.
 *  * Licensed under the Apache License, Version 2.0 (the "License");
 *  * you may not use this file except in compliance with the License.
 *  * You may obtain a copy of the License at
 *  *
 *  *     http://www.apache.org/licenses/LICENSE-2.0
 *  *
 *  * Unless required by applicable law or agreed to in writing, software
 *  * distributed under the License is distributed on an "AS IS" BASIS,
 *  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  * See the License for the specific language governing permissions and
 *  * limitations under the License.
 *
 */

//index.js
var h5Port;
window.addEventListener('message', function (event) {
    if (event.data == 'init_web_messageport') {
        if (event.ports[0] != null) {
            h5Port = event.ports[0]; // 1. 保存从ets侧发送过来的端口
            h5Port.onmessage = function (event) {
                console.log("hwd In html got message");
                // 2. 接收ets侧发送过来的消息.
                var result = event.data;
                console.log("In html got message, typeof: ", typeof (result));
                console.log("In html got message, result: ", (result));
                if (typeof (result) == "string") {
                    console.log("In html got message, String: ", result);
                    document.getElementById("msg").innerHTML = "title:" + result;
                } else {
                    console.log("In html got message, not support type");
                    document.getElementById("msg").innerHTML = "not support type";
                }
            }
            h5Port.onmessageerror = (event) => {
                console.error(`hwd In html Error receiving message: ${event}`);
            };
        }
    }
})

// // 使用h5Port往ets侧发送String类型的消息.
// function postStringToApp() {
//     if (h5Port) {
//         console.log("In html send string message");
//         h5Port.postMessage(true);
//         console.log("In html send string message end");
//     } else {
//         console.error("In html h5port is null, please init first");
//     }
// }