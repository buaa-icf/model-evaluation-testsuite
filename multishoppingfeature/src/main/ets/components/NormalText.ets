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

@Component
export struct NormalText {
  @Prop data: ResourceStr;
  @Prop fontSize: Resource;
  @Prop fontColor: Resource = $r('app.color.font_color_black_two');
  @Prop fontWeight: number;
  @Prop fontFamily: Resource;

  build() {
    Text(this.data)
      .fontFamily(this.fontFamily)
      .fontSize(this.fontSize)
      .fontColor(this.fontColor)
      .textAlign(TextAlign.Start)
      .lineHeight($r('app.float.text_line_height_five'))
      .fontWeight(this.fontWeight)
      .copyOption(CopyOptions.LocalDevice);
  }
}