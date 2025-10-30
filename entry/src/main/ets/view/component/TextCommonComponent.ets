@Component
export default struct TextCommonComponent {
  @Link content: ResourceStr; // 链接的内容文本资源
  private textImage?: Resource; // 文本左侧的图标资源
  private title?: ResourceStr; // 标题文本资源
   onItemClick: () => void = () => {}; // 点击事件回调函数

  build() {
    Row() { // 创建一个水平布局
      // 显示左侧图标
      Image(this.textImage !== undefined ? this.textImage : '')
        .width(26) // 设置图标宽度为26
        .height(26) // 设置图标高度为26
        .margin({ left: 12 }) // 设置左边距为12

      // 显示标题文本
      Text(this.title ?? '')
        .fontSize(17) // 设置字体大小为17
        .margin({ left: 16 }) // 设置左边距为16
        .height('100%') // 设置高度为100%
        .opacity(0.9) // 设置透明度为0.9

      // 显示内容文本
      Text(this.content ?? '')
        .fontSize(17) // 设置字体大小为17
        .opacity(0.9) // 设置透明度为0.9
        .textAlign(TextAlign.End) // 设置文本对齐方式为末尾对齐
        .textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置文本溢出时显示省略号
        .maxLines(1) // 设置最大行数为1
        .margin({
          left: 16, // 设置左边距为16
          right: 7 // 设置右边距为7
        })
        .height('100%') // 设置高度为100%
        .layoutWeight(1) // 设置布局权重为1
        .width('100%') // 设置宽度为100%

      // 显示右侧箭头图标
      Image($r('app.media.chevron_right'))
        .width(13) // 设置图标宽度为13
        .height(13) // 设置图标高度为13
        .margin({ right: 14 }) // 设置右边距为14
    }
    .margin({ top: 24 }) // 设置上边距为24
    .borderRadius(24) // 设置圆角半径为24
    .backgroundColor(Color.White) // 设置背景颜色为白色
    .width('100%') // 设置宽度为100%
    .height(64) // 设置高度为64
    .onClick(() => {
      if (this.onItemClick) {
        this.onItemClick();
      }
    }) // 设置点击事件回调
  }
}
