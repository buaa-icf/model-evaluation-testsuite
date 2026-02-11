import { HomeConstants as Const} from '../constant/HomeConstants';

/**
 * 根据偏移计算模式：0=语音录制，1=转文字，2=取消
 * @param offsetX
 * @param offsetY
 * @returns
 */
export function getMode(offsetX: number, offsetY: number): number {
  if (offsetX < 0) {
    return offsetY <= Const.GESTURE_DISTANCE ? Const.CANCEL : Const.VOICE;
  } else {
    return offsetY <= Const.GESTURE_DISTANCE ? Const.TEXT : Const.VOICE;
  }
}