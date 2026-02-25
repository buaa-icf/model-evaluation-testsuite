import { webview } from '@kit.ArkWeb';

@Component
export struct WebViewComponent {
  private webController: webview.WebviewController = new webview.WebviewController();
  @State pageUrl: string = '';

  aboutToAppear() {
  }

  build() {
    Column() {
      Web({ src: this.pageUrl, controller: this.webController })
    }
    .width('100%')
    .height('100%')
  }
}