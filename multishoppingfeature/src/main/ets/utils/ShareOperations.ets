import { systemShare } from '@kit.ShareKit';
import { common } from '@kit.AbilityKit';
import { uniformTypeDescriptor as utd } from '@kit.ArkData';

export default class ShareOperations {
  static async handelShare(context: common.UIAbilityContext): Promise<void> {
    let shareData: systemShare.SharedData = new systemShare.SharedData({
      utd: utd.UniformDataType.HYPERLINK,
      content: context.resourceManager.getStringByNameSync('https://xxx'),
      title: '华为商城',
      description: 'Pura 70 Ultra',
      label: '华为商城' // 单选模式时生效
    });
    let controller: systemShare.ShareController = new systemShare.ShareController(shareData);
    controller.show(context, {
      excludedAbilities: [systemShare.ShareAbilityType.COPY_TO_PASTEBOARD], // 从操作区排除复制操作
    });
  }
};