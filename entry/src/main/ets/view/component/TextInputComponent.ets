@Component
export default struct TextInputComponent {
  private inputImage?: Resource; // 文本输入框左侧的图标资源
  private hintText?: ResourceStr; // 输入框的占位符文本资源
  @Link text: string; // 输入框的文本内容，使用 @Link 进行双向绑定

  build() {
    Row() { // 创建一个水平布局
      // 显示左侧图标
      Image(this.inputImage !== undefined ? this.inputImage : '')
        .width(26) // 设置图标宽度为26
        .height(26) // 设置图标高度为26
        .margin({ left: 12 }) // 设置左边距为12

      // 创建文本输入框
      TextInput({ placeholder: this.hintText, text: this.text })
        .fontSize(17) // 设置字体大小为17
        .padding({ left: 12 }) // 设置左边距为12
        .backgroundColor(Color.White) // 设置背景颜色为白色
        .fontWeight(FontWeight.Normal) // 设置字体粗细为正常
        .fontStyle(FontStyle.Normal) // 设置字体样式为正常
        .fontColor(Color.Black) // 设置字体颜色为黑色
        .opacity(0.9) // 设置透明度为0.9
        .margin({ right: 32 }) // 设置右边距为32
        .layoutWeight(1) // 设置布局权重为1
        .height(48) // 设置高度为48
        .enableKeyboardOnFocus(false) // 获取焦点时禁用键盘
        .onChange((value: string) => { // 当输入内容改变时的回调
          this.text = value; // 更新绑定的文本内容
        })
    }
    .margin({ top: 24 }) // 设置上边距为24
    .borderRadius(24) // 设置圆角半径为24
    .backgroundColor(Color.White) // 设置背景颜色为白色
    .width('100%') // 设置宽度为100%
    .height(64) // 设置高度为64
  }
}
