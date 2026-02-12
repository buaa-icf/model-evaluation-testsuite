import common from '@ohos.app.ability.common';
import { display } from '@kit.ArkUI';
import { image } from '@kit.ImageKit';
import { SearchSimilarDialog } from './SearchSimilarDialog';
import CameraService from '../service/CameraService';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';
import { Constants } from '../../common/constants/CameraConstants';
import AlbumService from '../../common/service/AlbumService';
import { photoAccessHelper } from '@kit.MediaLibraryKit';

@Component
export struct CustomCamera {
  @Watch('init') @Link reinit: boolean;
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @Watch('onPermit') @Link userGrant: boolean; // 是否已申请相机权限
  @Watch('onChangeTab') @Prop tabNumber: number;
  @State displayHeight: number = 0; // 屏幕高度，单位vp
  @State displayWidth: number = 0; // 屏幕宽度，单位vp
  @State cameraHeight: number = 640; // 设置预览流高度，默认单位：vp
  @State cameraWidth: number = 360; // 设置预览流宽度，默认单位：vp
  @State offsetX: number = 0; // 设置预览流x轴方向偏移量，默认单位：vp
  @State offsetY: number = 0; // 设置预览流y轴方向偏移量，默认单位：vp
  private xcomponentController: XComponentController = new XComponentController;
  private surfaceId: string = '';
  @State url: string = '';
  dialogController: CustomDialogController = new CustomDialogController({
    builder: SearchSimilarDialog({
      uri: this.url, callback: () => {
        this.init();
      }
    }),
    autoCancel: true,
    alignment: DialogAlignment.Bottom,
    customStyle: true,
    cancel: () => {
      this.init();
    }
  });

  async onPermit(changedPropertyName: string) {
    if (this.userGrant) {
      await this.init();
    }
  }

  async init() {
    this.url = '';
    await CameraService.initCamera(this.surfaceId, this.getUIContext().getHostContext() as common.BaseContext, () => {
      this.dialogController.open();
    });
  }

  build() {
    Stack() {
      Column() {
        XComponent({
          type: XComponentType.SURFACE,
          controller: this.xcomponentController
        })
          .onLoad(async () => {
            this.surfaceId = this.xcomponentController.getXComponentSurfaceId();
            this.setDisplay(this.getUIContext());
            this.init();
          })
          .width(this.cameraWidth)
          .height(this.cameraHeight)
          .position({ x: this.offsetX, y: this.offsetY });
      };

      Column() {
        this.TopTool();
        Column() {
        }
        .layoutWeight(1)
        .width('90%');

        Stack() {
          Column() {
            Image($r('app.media.ic_album'))
              .height(50)
              .width(50);
            Text('相册')
              .fontSize($r('app.float.smaller_font_size'))
              .fontColor($r('app.color.eighty_alpha_white'));
          }
          .onClick(() => {
            this.openAlbum();
          })
          .margin({ left: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_SM ? '150vp' : '30%' });

          Image($r('app.media.ic_camera_btn'))
            .onClick(async () => await CameraService.takePicture())
            .height(68)
            .width(68);
        };
      };
    };
  }

  @Builder
  TopTool() {
    Column() {
      Column() {
        Text('拍照识图')
          .fontColor($r('app.color.eighty_alpha_white'));
      }.margin({ left: 24, right: 24, top: 24 });
    }
    .height(146)
    .width('100%');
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
      console.error(`Failed to getDefaultDisplaySync. Code: ${error.code}, message: ${error.message}`);
    }
  }

  async onChangeTab(changedPropertyName: string) {
    if (this.tabNumber === 1) {
      this.init();
    } else {
      // 切换到其他tab时，需要停止并释放当前相机流，否则下次tab切换回来时会开启失败
      await CameraService.releaseCamera();
    }
  }

  openAlbum() {
    AlbumService.selectPicture((result: photoAccessHelper.PhotoSelectResult) => {
      this.url = result.photoUris[0];
      this.dialogController.open();
    });
  }
}
