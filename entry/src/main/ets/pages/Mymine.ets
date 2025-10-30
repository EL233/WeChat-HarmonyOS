import { WeChatItemStyle, MyDivider } from '../models/CommonStyle';
import { router } from '@kit.ArkUI';
import { PersonalInformation } from '../view/PersonalInformation';
import CommonConstants from '../common/constants/CommonConstants';

@Component
export default struct Mymine {
  private imageTitle: string = "title.png"

  @Provide('NavPathStack')
  pathStack: NavPathStack = new NavPathStack();

  @Builder
  PagesMap(name: string) {
    if (name === 'PersonalInformation') {
      // 如果名称为 'PersonalInformation'，则创建个人信息页面组件
      PersonalInformation()
    }
  }

  build() {
    Navigation(this.pathStack) {

      Column() {
        // 用户信息部分
        Image($rawfile(this.imageTitle))
          .height(144)
          .width('100%')
          .onClick(() => {
            this.pathStack.pushPath({ name: 'PersonalInformation'});
          })

        // 列表项 - 服务
        WeChatItemStyle({ imageSrc: "pay.png", text: "服务" })
        MyDivider()

        // 列表项 - 收藏
        WeChatItemStyle({ imageSrc: "favorites.png", text: "收藏" })
        MyDivider({ style: '1' })

        // 列表项 - 朋友圈
        WeChatItemStyle({ imageSrc: "moments2.png", text: "朋友圈" })
        MyDivider({ style: '1' })

        // 列表项 - 视频号
        WeChatItemStyle({ imageSrc: "video.png", text: "视频号" })
        MyDivider({ style: '1' })

        // 列表项 - 卡包
        WeChatItemStyle({ imageSrc: "card.png", text: "卡包" })
        MyDivider({ style: '1' })

        // 列表项 - 表情
        WeChatItemStyle({ imageSrc: "emoticon.png", text: "表情" })
        MyDivider()

        // 列表项 - 设置
        WeChatItemStyle({ imageSrc: "setting.png", text: "设置" })
        MyDivider()

        // 添加一个空白组件，占据剩余空间，使按钮固定在底部。
        Blank()

        // Logout 按钮
        Button($r('app.string.setting_button'), { type: ButtonType.Capsule })
          .onClick(() => {
            router.replaceUrl({ url: 'pages/LoginPage' }); // 跳转到登录页面
          })
            // 设置按钮宽度为常量 BUTTON_WIDTH。
          .width(CommonConstants.BUTTON_WIDTH)
            // 设置按钮高度为资源文件中定义的 login_button_height。
          .height($r('app.float.login_button_height'))
            // 设置字体大小为资源文件中定义的 normal_text_size。
          .fontSize($r('app.float.normal_text_size'))
            // 设置字体颜色为资源文件中定义的 setting_button_fontColor。
          .fontColor($r('app.color.setting_button_fontColor'))
            // 设置字体粗细为中等。
          .fontWeight(FontWeight.Medium)
            // 设置背景颜色为资源文件中定义的 setting_button_backgroundColor。
          .backgroundColor($r('app.color.setting_button_backgroundColor'))
            // 设置下外边距为资源文件中定义的 setting_button_bottom，左外边距为 20vp。
          .margin({
            bottom: $r('app.float.setting_button_bottom'),
            left: '20vp'
          })

      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')
      .height('100%')
    }
    // 指定页面映射函数
    .navDestination(this.PagesMap)
    // 设置导航模式为栈模式
    .mode(NavigationMode.Stack)
    // 隐藏工具栏
    .hideToolBar(true)
    // 扩展安全区域，覆盖系统安全区域的顶部和底部
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])

  }
}
