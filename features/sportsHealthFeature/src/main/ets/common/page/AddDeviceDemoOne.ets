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

import { ble, constant } from '@kit.ConnectivityKit';
import { ArrayList, HashMap } from '@kit.ArkTS';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';

export class CommodityOne {
  data: Array<ble.ScanResult> = [];
  image: string = '';

  constructor(data: Array<ble.ScanResult>, image: string) {
    this.data = data;
    this.image = image;
  }
}

function generateRandomNumber(min: number, max: number) {
  let rand = cryptoFramework.createRandom();
  let randData = rand.generateRandomSync(1);
  return Math.floor((randData.data[0] * (max - min + 1)) / 256 + min);
}

@Component
export struct AddDeviceDemoOne {
  @State commodityDataOne: CommodityOne[] = [];
  @State gattClient: ble.GattClientDevice | undefined = undefined;
  @State connectState: ble.ProfileConnectionState = constant.ProfileConnectionState.STATE_DISCONNECTED;
  deviceIds: ArrayList<string> = new ArrayList();
  @State connectedDeviceId: string = '';
  @StorageLink('connectedDeviceMap') connectedDeviceMap: HashMap<string, ble.ScanResult> = new HashMap();
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageLink('deviceList') deviceList: Array<string> = [];

  aboutToAppear(): void {
    this.startScan();
    this.onBLEDeviceFind();
  }

  onPageHide(): void {
    this.stopScan();
    this.offBLEDeviceFind();
  }

  startScan() {
    try {
      let scanFilter: ble.ScanFilter = {};
      let scanOptions: ble.ScanOptions = {
        interval: 1000,
        dutyMode: ble.ScanDuty.SCAN_MODE_LOW_LATENCY,
        matchMode: ble.MatchMode.MATCH_MODE_STICKY,
      };
      ble.startBLEScan([scanFilter], scanOptions);
    } catch (err) {
    }
  }

  stopScan() {
    try {
      ble.stopBLEScan();
    } catch (err) {
    }
  }

  onBLEDeviceFind() {
    ble.on('BLEDeviceFind', (data: Array<ble.ScanResult>) => {
      if (data[0].deviceName !== '' && data[0].connectable && this.deviceIds.getIndexOf(data[0].deviceId) < 0) {
        this.deviceIds.add(data[0].deviceId);
        let b = generateRandomNumber(26, 30);
        let one = new CommodityOne(data, 'app.media.img_' + b);
        if (this.commodityDataOne.length < 5) {
          this.commodityDataOne.push(one);
          this.commodityDataOne.reverse();
        }
      }
    });
  }

  offBLEDeviceFind() {
    try {
      ble.off('BLEDeviceFind');
    } catch (err) {
    }
  }

  getConnect(device: ble.ScanResult) {
    this.gattClient = ble.createGattClientDevice(device.deviceId);
    this.gattClient.connect();
    this.onBLEConnectionStateChange(device);
  }

  disconnectServer(device: ble.ScanResult) {
    if (!device) {
      return;
    }
    if (this.gattClient && this.connectState !== constant.ProfileConnectionState.STATE_DISCONNECTED) {
      this.gattClient.disconnect();
    }
  }

  onBLEConnectionStateChange(device: ble.ScanResult) {
    if (this.gattClient) {
      this.gattClient.on('BLEConnectionStateChange', (state: ble.BLEConnectionChangeState) => {
        this.connectedDeviceId = state.deviceId;
        this.connectState = state.state;
        if (state.state === constant.ProfileConnectionState.STATE_CONNECTED) {
          this.connectedDeviceMap.set(device.deviceName, device);
          if (this.deviceList.indexOf(device.deviceName) < 0) {
            this.deviceList.push(device.deviceName);
          }
        }
      });
    }
  }

  offBLEConnectionStateChange(device: ble.ScanResult) {
    this.gattClient = ble.createGattClientDevice(device.deviceId);
    if (this.gattClient) {
      this.gattClient.off('BLEConnectionStateChange');
    }
  }

  @Builder
  getBleUI() {
    ForEach(this.commodityDataOne, (item: CommodityOne) => {
      Stack({ alignContent: Alignment.TopStart }) {
        Image($r(item.image)).width('340vp').height('64vp').margin({ top: 12, left: 10 });
        Row().width('200vp').height(40).backgroundColor(Color.White).margin({ top: 30, left: 60 });
        Row() {
          Text(item.data[0].deviceName).fontWeight(FontWeight.Bold).margin({ top: 35, left: 65 });
        };

        Row()
          .backgroundColor('#f3f3f3')
          .width('80vp')
          .height('31vp')
          .margin({ top: 30, left: 260 })
          .borderRadius(20);
        if (this.connectState === constant.ProfileConnectionState.STATE_CONNECTING &&
          item.data[0].deviceId === this.connectedDeviceId) {
          Row().backgroundColor(Color.White).width('80vp').height('50vp').margin({ top: 20, left: 260 });
          LoadingProgress().height(40).width(50).margin({ right: '10vp' }).margin({ top: 27, left: 275 });
        } else if (this.connectState === constant.ProfileConnectionState.STATE_DISCONNECTED &&
          item.data[0].deviceId === this.connectedDeviceId) {
          Text('连接').fontWeight(FontWeight.Bold).margin({ top: 37, left: 278 }).fontColor('#fb6522')
            .onClick(() => {
              if (this.connectState === constant.ProfileConnectionState.STATE_CONNECTED &&
                item.data[0].deviceId === this.connectedDeviceId) {
                this.disconnectServer(item.data[0]);
              } else {
                this.getConnect(item.data[0]);
              }
            });
        } else if (this.connectState === constant.ProfileConnectionState.STATE_CONNECTED &&
          item.data[0].deviceId === this.connectedDeviceId) {
          Text('已连接').fontWeight(FontWeight.Bold).margin({ top: 37, left: 278 }).fontColor('#fb6522');
        } else {
          Text('连接').fontWeight(FontWeight.Bold).margin({ top: 37, left: 285 }).fontColor('#fb6522')
            .onClick(() => {
              if (this.connectState === constant.ProfileConnectionState.STATE_CONNECTED &&
                item.data[0].deviceId === this.connectedDeviceId) {
                this.disconnectServer(item.data[0]);
              } else {
                this.getConnect(item.data[0]);
              }
            });
        }
      }.margin({ left: -30 });
    });
  }

  build() {
    NavDestination() {
      Column() {
        Image($r('app.media.img_25')).width('140vp').height('48vp').margin({ top: 16, left: -220 });
        Scroll() {
          Column() {
            this.getBleUI();
            Stack() {
              Image($r('app.media.img_33')).width('340vp').height('40vp').margin({ top: 64, left: 10 });
              Row()
                .width(100)
                .height(50)
                .backgroundColor(Color.White)
                .margin({ top: 32, left: 240 })
                .opacity(0);
            };
          };
        };
      }
      .height('100%')
      .width('100%');
    }
    .title('添加设备')
    .padding({
      top: 30
    })
    .backgroundColor('#f1f3f5');
  }
}