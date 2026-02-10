import { abilityAccessCtrl, common, PermissionRequestResult, Permissions } from '@kit.AbilityKit';
import { geoLocationManager } from '@kit.LocationKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';

const PERMISSIONS: Array<Permissions> = ['ohos.permission.APPROXIMATELY_LOCATION'];
const AUTHED = 0;

// 唤起授权弹窗
export async function reqPermissionsFromUser(permissions: Array<Permissions>,
  context: common.UIAbilityContext): Promise<PermissionRequestResult> {
  let atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
  return await atManager.requestPermissionsFromUser(context, permissions);
}

export function getCurrentLocation(context: common.UIAbilityContext, callback: Function) {
  reqPermissionsFromUser(PERMISSIONS, context)
    .then((permissionRequestResult: PermissionRequestResult) => {
      if (permissionRequestResult.authResults[0] === AUTHED) {
        // 已授权状态才能调用获取位置API
        geoLocationManager.getCurrentLocation((err, location: geoLocationManager.Location) => {
          if (err) {
            hilog.error(0x0000, 'testTag', `Failed to get location, code: ${err?.code}, message: ${err?.message}`);
            return;
          }
          hilog.info(0x0000, 'testTag', `Succeeded in obtaining the current location of the user`);
          callback(location)
        });
      }
    })
    .catch((err: BusinessError) => {
      hilog.error(0x0000, 'testTag', `Failed request permissions, code: ${err?.code}, message: ${err?.message}`);
    })
}