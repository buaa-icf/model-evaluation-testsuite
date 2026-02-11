import { camera, cameraPicker } from '@kit.CameraKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

export class PictureRecognize {
  private cameraPosition: Array<camera.CameraPosition> = [
    camera.CameraPosition.CAMERA_POSITION_UNSPECIFIED,
    camera.CameraPosition.CAMERA_POSITION_BACK,
    camera.CameraPosition.CAMERA_POSITION_FRONT
  ];
  private mediaType: Array<cameraPicker.PickerMediaType> = [
    cameraPicker.PickerMediaType.PHOTO, cameraPicker.PickerMediaType.VIDEO
  ];

  async recognize(callback: Function, uiContext: UIContext) {
    try {
      let pickerProfile: cameraPicker.PickerProfile = { cameraPosition: this.cameraPosition[1] };
      // Configure to photo mode
      let pickerResult: cameraPicker.PickerResult = await cameraPicker.pick(uiContext.getHostContext(),
        [this.mediaType[0]], pickerProfile);
      hilog.info(0x0000, ' ', 'the pick pickerResult is:' + JSON.stringify(pickerResult));
      callback(pickerResult.resultUri);
    } catch (error) {
      let err = error as BusinessError;
      hilog.error(0x0000, '', `the pick call failed. error code: ${err.code}`);
    }
  }
}