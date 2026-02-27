import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError, pasteboard } from '@kit.BasicServicesKit';
import { geoLocationManager } from '@kit.LocationKit';
import { autoFillManager, common } from '@kit.AbilityKit';
import { i18n } from '@kit.LocalizationKit';
import { PersonInfo } from '../viewmodel/OrderModel';
import { isNotEmpty } from '../utils/Utils';
import { getCurrentLocation } from '../utils/LocationManager';

// 默认经纬度的值, 下面经纬度是以北京市天安门对应的值为样例
const INIT_LAT = 39.5;
const INIT_LON = 116.2;

interface Location {
  latitude: number;
  longitude: number;
}

@Extend(Text)
function textStyle() {
  .width(76)
  .textAlign(TextAlign.Start)
  .fontSize(16)
  .fontWeight(FontWeight.Bold);
}

@Builder
export function AddressFormPageBuilder() {
  AddressFormPage();
}

@Component
export struct AddressFormPage {
  @Consume('pageInfo') pageInfo: NavPathStack;
  @State personInfo: PersonInfo = {};
  @State isClicked: boolean = false;
  @State btnOpacity: number = 0.5;
  @State message: string = !this.personInfo.name || !this.personInfo.phone || !this.personInfo.stressAddress ?
    '' : this.personInfo.name + '，' + this.personInfo.phone + '，' + this.personInfo.stressAddress;
  private location: Location = {
    latitude: INIT_LAT,
    longitude: INIT_LON
  };

  aboutToAppear() {
    getCurrentLocation(this.getUIContext().getHostContext() as common.UIAbilityContext,
      (location: geoLocationManager.Location) => {
        this.location.latitude = location.latitude;
        this.location.longitude = location.longitude;
      });
  }

  public isUsLanguage(): boolean {
    let result: string = '';
    try {
      result = i18n.System.getSystemLanguage();
    } catch (error) {
      hilog.error(0x0000, 'testTag', 'Failed to get system language');
    }
    return result.toLowerCase() === 'en-latn-us';
  }

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Column({ space: 12 }) {
          Row({ space: 8 }) {
            Row() {
              Text('收货人').textStyle();
            };

            Column() {
              TextInput({ placeholder: '姓名', text: this.personInfo.name })
                .backgroundColor($r('sys.color.white'))
                .contentType(ContentType.PERSON_FULL_NAME)
                .onChange((val: string) => {
                  this.personInfo.name = val;
                  this.checkInput();
                });
              Divider()
                .strokeWidth(1)
                .color(Color.Grey)
                .margin({ left: 10 });
            }
            .layoutWeight(1);
          };

          Row({ space: 8 }) {
            Row() {
              Text('联系电话').textStyle();
            };

            Column() {
              TextInput({ placeholder: '手机号码', text: this.personInfo.phone })
                .backgroundColor($r('sys.color.white'))
                .contentType(ContentType.PHONE_NUMBER)
                .onChange((val: string) => {
                  this.personInfo.phone = val;
                  this.checkInput();
                });
              Divider()
                .strokeWidth(1)
                .color(Color.Grey)
                .margin({ left: 10 });
            }
            .layoutWeight(1);
          };

          Row({ space: 8 }) {
            Row() {
              Text('详细地址').textStyle();
            };

            Column() {
              TextInput({ placeholder: '带街道的详细地址', text: this.personInfo.stressAddress })
                .backgroundColor($r('sys.color.white'))
                .contentType(ContentType.DETAIL_INFO_WITHOUT_STREET)
                .onChange(async (val: string) => {
                  hilog.info(0x0000, 'testTag', 'onChange');
                  this.personInfo.stressAddress = val;
                  this.checkInput();
                });
              Divider()
                .strokeWidth(1)
                .color(Color.Grey)
                .margin({ left: 10 });
            }
            .layoutWeight(1);
          };
        }
        .width('100%')
        .backgroundColor($r('sys.color.white'))
        .borderRadius(16)
        .padding({
          left: 20,
          right: 10,
          top: 10,
          bottom: 20
        });

        Column() {
          TextArea({
            placeholder: '粘贴收货人姓名、手机号、收货地址，可快速填写收货信息',
            text: this.message
          })
            .backgroundColor($r('sys.color.white'));
          Row() {
            PasteButton().onClick((event: ClickEvent, result: PasteButtonOnClickResult) => {
              if (PasteButtonOnClickResult.SUCCESS === result) {
                pasteboard.getSystemPasteboard().getData((err: BusinessError, pasteData: pasteboard.PasteData) => {
                  this.message = pasteData.getPrimaryText();
                });
              }
            });
          }
          .width('100%')
          .justifyContent(FlexAlign.End)
          .margin({ top: 10 });
        }
        .width('100%')
        .backgroundColor($r('sys.color.white'))
        .borderRadius(16)
        .padding({
          left: 10,
          right: 10,
          top: 10,
          bottom: 20
        });

        Button('保存')
          .opacity(this.personInfo.name && this.personInfo.phone && this.personInfo.stressAddress ?
            1 : this.btnOpacity)
          .width('100%')
          .onClick(() => {
            if (!this.isClicked && this.btnOpacity === 1) {
              this.isClicked = true;
              AppStorage.setOrCreate('existAddress', true);
              try {
                autoFillManager.requestAutoSave(this.getUIContext(), {
                  onSuccess: () => {
                    hilog.info(0x0000, 'testTag', 'Succeeded in saving request');

                  },
                  onFailure: () => {
                    hilog.info(0x0000, 'testTag', 'Failed to save request');
                  }
                });
              } catch (error) {
                console.error(`catch error, code: ${(error as BusinessError).code}, message: ${(error as BusinessError).message}`);
              }

              setTimeout(() => {
                this.isClicked = false;
              }, 2000);
              AppStorage.setOrCreate('currentAddress', this.personInfo);
              let addressInfos = AppStorage.get<PersonInfo[]>('addressInfos');
              if (addressInfos) {
                addressInfos.push(this.personInfo);
              }
              AppStorage.setOrCreate('addressInfos', addressInfos ? addressInfos : [this.personInfo]);
              this.pageInfo.pop(this.personInfo);
            }
          })
          .margin({ top: 310 });
      }
      .padding({ left: 16, right: 16 })
      .margin({ top: 12 })
      .alignItems(HorizontalAlign.Center)
      .height('100%')
      .width('100%');
    }
    .title('新增收货地址')
    .padding({ top: AppStorage.get<string>('topAvoid') || 0 })
    .backgroundColor('#F2F3F5');
  }

  checkInput() {
    let res =
      isNotEmpty(this.personInfo.name) && isNotEmpty(this.personInfo.phone) &&
      isNotEmpty(this.personInfo.stressAddress);
    if (res) {
      this.btnOpacity = 1;
    }
  }
}