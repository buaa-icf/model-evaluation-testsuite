
import { CodeModel } from '../viewmodel/CodeModel';
import { image } from '@kit.ImageKit';

@Component
export struct OtherCode {
  @State pixelMap: image.PixelMap | undefined = undefined;
  private codeModel: CodeModel = new CodeModel();

  async aboutToAppear() {
    this.codeModel.setCityName('其他城市');
    this.pixelMap = await this.codeModel.getQRCodeTextFromCity();
  }

  build() {
    Column() {
      if (this.pixelMap) {
        Image(this.pixelMap).width(200).height(200)
      }
    }
  }
}
