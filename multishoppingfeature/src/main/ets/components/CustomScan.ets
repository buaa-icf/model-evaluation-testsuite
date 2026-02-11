import { scanCore, scanBarcode, customScan, detectBarcode } from '@kit.ScanKit';
// 导入功能涉及的权限申请、回调接口
import { display } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { SearchSimilarDialog } from './SearchSimilarDialog';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import AlbumService from '@ohos/common/src/main/ets/service/AlbumService';

export const TAG: string = '[customScanPage]';

@Component
export struct CustomScan {
  @Watch('init') @Link reinit: boolean;
  @Watch('onPermit') @Prop userGrant: boolean; // 是否已申请相机权限
  @Watch('onChangeTab') @Prop tabNumber: number;
  @State surfaceId: string = ''; // xComponent组件生成id
  @State cameraHeight: number = 640; // 设置预览流高度，默认单位：vp
  @State cameraWidth: number = 360; // 设置预览流宽度，默认单位：vp
  @State offsetX: number = 0; // 设置预览流x轴方向偏移量，默认单位：vp
  @State offsetY: number = 0; // 设置预览流y轴方向偏移量，默认单位：vp
  @State displayHeight: number = 0; // 屏幕高度，单位vp
  @State displayWidth: number = 0; // 屏幕宽度，单位vp
  @State scanResult: Array<scanBarcode.ScanResult> = []; // 扫码结果
  private mXComponentController: XComponentController = new XComponentController();
  dialogController: CustomDialogController = new CustomDialogController({
    builder: SearchSimilarDialog({
      codeValue: this.scanResult[0]?.originalValue || '-1', callback: () => {
        this.initCamera();
      }, uri: ''
    }),
    autoCancel: true,
    alignment: DialogAlignment.Bottom,
    customStyle: true,
    cancel: () => {
      this.initCamera();
    }
  });

  init() {
    if (!this.userGrant) {
      return;
    }
    let options: scanBarcode.ScanOptions = {
      scanTypes: [scanCore.ScanType.ALL],
      enableMultiMode: false,
      enableAlbum: true
    };
    // 自定义启动第二步：设置预览流布局尺寸
    this.setDisplay(this.getUIContext());
    try {
      // 自定义启动第三步，初始化接口
      customScan.init(options);
    } catch (error) {
      hilog.error(0x0001, TAG, `Failed to init customScan. Code: ${error.code}, message: ${error.message}`);
    }
    this.initCamera();
  }

  // 竖屏时获取屏幕尺寸，设置预览流全屏示例
  setDisplay(uiContext: UIContext) {
    try {
      // 默认竖屏
      let displayClass = display.getDefaultDisplaySync();
      this.displayHeight = uiContext.px2vp(displayClass.height);
      this.displayWidth = uiContext.px2vp(displayClass.width);
      let maxLen: number = Math.max(this.displayWidth, this.displayHeight);
      let minLen: number = Math.min(this.displayWidth, this.displayHeight);
      const RATIO: number = 16 / 9;
      this.cameraHeight = maxLen;
      this.cameraWidth = maxLen / RATIO;
      this.offsetX = (minLen - this.cameraWidth) / 2;
    } catch (error) {
      hilog.error(0x0001, TAG, `Failed to getDefaultDisplaySync. Code: ${error.code}, message: ${error.message}`);
    }
  }

  initCamera() {
    hilog.info(0x0001, TAG, `start to initCamera.`);
    this.customScanStop();
    this.customScanRelease();
    this.scanResult = [];
    let viewControl: customScan.ViewControl = {
      width: this.cameraWidth,
      height: this.cameraHeight,
      surfaceId: this.surfaceId
    };
    try {
      // 自定义启动第四步，请求扫码接口，通过Promise方式回调
      customScan.start(viewControl)
        .then(async (result: Array<scanBarcode.ScanResult>) => {
          hilog.info(0x0001, TAG, `result: ${JSON.stringify(result)}`);
          if (result.length) {
            // 解析码值结果跳转应用服务页
            this.scanResult = result;
            // 获取到扫描结果后暂停相机流
            this.customScanStop();
            this.dialogController.open();
          }
        })
        .catch((err: BusinessError) => {
          hilog.error(0x0001, TAG, `Failed to start customScan. error: ${err}`);
        });
    } catch (error) {
      hilog.error(0x0001, TAG, `Failed to start customScan. Code: ${error.code}, message: ${error.message}`);
    }
  }

  customScanStop() {
    try {
      customScan.stop();
    } catch (error) {
      hilog.error(0x0001, TAG, `Failed to stop customScan. Code: ${error.code}, message: ${error.message}`);
    }
  }

  customScanRelease() {
    try {
      // 自定义相机流释放接口
      customScan.release().then(() => {
        hilog.info(0x0001, TAG, 'Succeeded in releasing customScan by promise.');
      }).catch((error: BusinessError) => {
        hilog.error(0x0001, TAG,
          `Failed to release customScan by promise. Code: ${error.code}, message: ${error.message}`);
      });
    } catch (error) {
      hilog.error(0x0001, TAG, `Failed to release customScan. Code: ${error.code}, message: ${error.message}`);
    }
  }

  // 自定义扫码界面的顶部返回按钮和扫码提示
  @Builder
  TopTool() {
    Column() {
      Column() {
        Text('扫描二维码/条形码')
          .fontColor($r('app.color.eighty_alpha_white'));
      }.margin({ left: 24, right: 24, top: 24 });
    }
    .height(146)
    .width('100%');
  }

  build() {
    Stack() {
      Column() {
        XComponent({
          type: XComponentType.SURFACE,
          controller: this.mXComponentController
        })
          .onLoad(async () => {
            // 获取XComponent组件的surfaceId
            this.surfaceId = this.mXComponentController.getXComponentSurfaceId();
            hilog.info(0x0001, TAG, `Succeeded in getting surfaceId: ${this.surfaceId}`);
            this.init();
          })
          .width(this.cameraWidth)
          .height(this.cameraHeight)
          .position({ x: this.offsetX, y: this.offsetY });
      }
      .height('100%')
      .width('100%');

      Column() {
        this.TopTool();
        Column() {
        }
        .layoutWeight(1)
        .width('90%');

        Column() {
          Image($r('app.media.ic_album'))
            .height(50)
            .width(50);
          Text('相册')
            .fontSize($r('app.float.smaller_font_size'))
            .fontColor($r('app.color.eighty_alpha_white'));
        }
        .onClick(() => {
          this.scanImage();
        })
        .margin({ left: 30, right: 50 });
      };
    }
    // 建议相机流设置为全屏
    .width('100%')
    .height('100%');
  }

  onPermit(changedPropertyName: string) {
    if (this.userGrant) {
      this.init();
    }
  }

  onChangeTab(changedPropertyName: string) {
    if (this.tabNumber === 0) {
      this.initCamera();
    } else {
      // 切换到其他tab时，需要停止并释放当前相机流，否则下次tab切换回来时会开启失败
      this.customScanStop();
      this.customScanRelease();
    }
  }

  scanImage() {

    AlbumService.selectPicture((result: photoAccessHelper.PhotoSelectResult) => {
      // 定义识码参数options
      let options: scanBarcode.ScanOptions = {
        scanTypes: [scanCore.ScanType.ALL],
        enableMultiMode: true,
        enableAlbum: true
      };
      // 定义识码参数inputImage，其中uri为picker选择图片
      let inputImage: detectBarcode.InputImage = { uri: result.photoUris[0] };
      try {
        // 调用图片识码接口
        detectBarcode.decode(inputImage, options,
          (error: BusinessError, result: Array<scanBarcode.ScanResult>) => {
            if (error && error.code) {
              hilog.error(0x0001, '[Scan Sample]',
                `Failed to get ScanResult by callback with options. Code: ${error.code}, message: ${error.message}`);
              return;
            }
            hilog.info(0x0001, '[Scan Sample]',
              `Succeeded in getting ScanResult by callback with options, result is ${JSON.stringify(result)}`);

            this.scanResult = result;
            this.dialogController.open();
          });
      } catch (error) {
        hilog.error(0x0001, '[Scan Sample]',
          `Failed to detectBarcode. Code: ${error.code}, message: ${error.message}`);
      }
    });
  }
}
