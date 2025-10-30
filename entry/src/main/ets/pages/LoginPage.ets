import { promptAction, router } from '@kit.ArkUI';
import { AxiosResponse } from '@ohos/axios';
import CommonConstants from '../common/constants/CommonConstants';
import { login, sendCode } from '../http/Api';

@Entry
@Component
struct LoginPage {
  @State account: string = '';
  @State password: string = '';
  @State isShowProgress: boolean = false;
  private timeOutId: number = -1;
  @StorageLink('token') token: string = '';


  @Builder
  imageButton(src: Resource) {
    Button({ type: ButtonType.Circle, stateEffect: true }) { // 创建圆形按钮，启用状态效果
      Image(src)// 在按钮内显示图片
        .height($r('app.float.other_login_image_size'))// 设置按钮高度
        .width($r('app.float.other_login_image_size'))// 设置按钮宽度
        .backgroundColor($r('app.color.background')) // 设置按钮背景颜色
    }
  }

  async login(): Promise<void> {
    if (this.account === '' || this.password === '') {
      promptAction.showToast({
        message: $r('app.string.input_empty_tips')
      });
    }
    else{
      if (this.account === '123'&& this.password === '123456'){
        router.replaceUrl({url:'pages/Index'});
      }else {
        promptAction.showToast({
          message:$r('app.string.incorrect_account_or_password')
        });
      }/*else {
      const response: AxiosResponse = await login(this.account, this.password)
      this.token = response.data.data;
      console.log('打印token',this.token)
      router.replace({ url: 'pages/Index'});*/
    }
  }

  async code(): Promise<void> {
    if (this.account === '') {
      promptAction.showToast({
        message: $r('app.string.input_empty_tips')
      });
    } else {
      const response: AxiosResponse = await sendCode(this.account)
      this.password = response.data.data
    }
  }

  aboutToDisappear() {
    clearTimeout(this.timeOutId); // 清除定时器
    this.timeOutId = -1; // 重置定时器ID
  }

  build() {
    Column() { // 使用列布局组织页面元素
      // Logo图片
      Image($r("app.media.logo"))// 显示应用程序Logo
        .width($r('app.float.logo_image_size'))// 设置Logo宽度
        .height($r('app.float.logo_image_size'))// 设置Logo高度
        .margin({
          top: $r('app.float.logo_margin_top'),
          bottom: $r('app.float.logo_margin_bottom')
        }) // 设置上下外边距

      // 页面标题
      Text($r('app.string.huali_college'))// 显示"登录"标题
        .fontSize($r('app.float.page_title_text_size'))// 设置标题字体大小
        .fontWeight(FontWeight.Medium)// 设置标题字体粗细
        .fontColor($r('app.color.title_text_color')) // 设置标题字体颜色

      // 副标题
      Text($r('app.string.login_more'))// 显示副标题
        .fontSize($r('app.float.normal_text_size'))// 设置副标题字体大小
        .fontColor($r('app.color.login_more_text_color'))// 设置副标题字体颜色
        .margin({
          bottom: $r('app.float.login_more_margin_bottom'),
          top: $r('app.float.login_more_margin_top')
        }) // 设置上下外边距

      // 账户输入框
      TextInput({ placeholder: $r('app.string.account') })// 创建账户输入框，占位符为“账户”
        .maxLength(CommonConstants.INPUT_ACCOUNT_LENGTH)// 设置最大输入长度
        .type(InputType.Number)// 设置输入类型为数字
        .inputStyle()// 应用自定义输入框样式
        .onChange((value: string) => { // 监听输入变化
          this.account = value; // 更新账户状态变量
        });

      // 分割线
      Line().lineStyle(); // 添加分割线并应用自定义样式

      // 密码输入框
      TextInput({ placeholder: $r('app.string.password'),text:this.password })// 创建密码输入框，占位符为“密码”
        .maxLength(CommonConstants.INPUT_PASSWORD_LENGTH)// 设置最大输入长度
        .type(InputType.Password)// 设置输入类型为密码
        .inputStyle()// 应用自定义输入框样式
        .onChange((value: string) => { // 监听输入变化
          this.password = value; // 更新密码状态变量
        });

      // 分割线
      Line().lineStyle(); // 添加分割线并应用自定义样式

      // 短信登录和忘记密码文本
      Row() {
        Text("获取短信验证码").fontColor(Color.Blue) .fontSize(12).margin({ left:5})
          .onClick(async ()=>{
            this.code();
          })
        Text("忘记密码").fontColor(Color.Blue) .fontSize(12)
      }.width('100%').justifyContent(FlexAlign.SpaceBetween)


      // 登录按钮
      Button($r('app.string.login'), { type: ButtonType.Capsule })
      .width(CommonConstants.BUTTON_WIDTH) // 设置按钮宽度
      .height($r('app.float.login_button_height')) // 设置按钮高度
      .fontSize($r('app.float.normal_text_size')) // 设置按钮字体大小
      .fontWeight(FontWeight.Medium) // 设置按钮字体粗细
      .backgroundColor($r('app.color.login_button_color')) // 设置按钮背景颜色
      .margin({
        top: $r('app.float.login_button_margin_top'),
        bottom: $r('app.float.login_button_margin_bottom')
      }) // 设置上下外边距
      .onClick(() => { // 绑定点击事件
        this.login(); // 调用登录方法
      })

      // 注册账户文本
      Text($r('app.string.register_account'))// 显示"注册账户"
        .fontColor($r('app.color.login_blue_text_color'))// 设置字体颜色为蓝色
        .fontSize($r('app.float.normal_text_size'))// 设置字体大小
        .fontWeight(FontWeight.Medium) // 设置字体粗细

      // 如果 isShowProgress 为 true，显示加载进度条
      if (this.isShowProgress) { // 根据状态变量决定是否显示
        LoadingProgress()// 创建加载进度条
          .color($r('app.color.loading_color'))// 设置进度条颜色
          .width($r('app.float.login_progress_size'))// 设置进度条宽度
          .height($r('app.float.login_progress_size'))
          .margin({ top: $r('app.float.login_progress_margin_top') }) // 设置外边距
      }
      Blank()

      // 其他登录方式文本
      Text($r('app.string.other_login_method'))// 显示"其他登录方式"
        .fontColor($r('app.color.other_login_text_color'))// 设置字体颜色
        .fontSize($r('app.float.little_text_size'))// 设置字体大小
        .fontWeight(FontWeight.Medium)// 设置字体粗细
        .margin({
          top: $r('app.float.other_login_margin_top'),
          bottom: $r('app.float.other_login_margin_bottom')
        }) // 设置上下外边距

      // 其他登录方式的图片按钮
      Row({ space: CommonConstants.LOGIN_METHODS_SPACE }) { // 使用行布局排列三个图片按钮，设置间距
        this.imageButton($r('app.media.login_method1')) // 创建第一个图片按钮
        this.imageButton($r('app.media.login_method2')) // 创建第二个图片按钮
        this.imageButton($r('app.media.login_method3')) // 创建第三个图片按钮
      }
    }
    .backgroundColor($r('app.color.background'))
    .height(CommonConstants.FULL_PARENT) // 设置高度为父组件的100%
    .width(CommonConstants.FULL_PARENT) // 设置宽度为父组件的100%
    .padding({
      left: $r('app.float.page_padding_hor'), // 左内边距
      right: $r('app.float.page_padding_hor'), // 右内边距
      bottom: $r('app.float.login_page_padding_bottom') // 下内边距
    }) // 设置页面内边距
  }
}

    @Extend(TextInput) function inputStyle() {
      .placeholderColor($r('app.color.placeholder_color')) // 设置占位符颜色
        .height($r('app.float.login_input_height')) // 设置输入框高度
        .fontSize($r('app.float.big_text_size')) // 设置字体大小
        .backgroundColor($r('app.color.background')) // 设置背景颜色
        .width(CommonConstants.FULL_PARENT) // 设置宽度为父组件的100%
        .padding({ left: CommonConstants.INPUT_PADDING_LEFT }) // 设置左内边距
        .margin({ top: $r('app.float.input_margin_top') }) // 设置上外边距
    }

    @Extend(Line)
    function lineStyle() {
      .width(CommonConstants.FULL_PARENT) // 设置宽度为父组件的100%
        .height($r('app.float.line_height')) // 设置线条高度
        .backgroundColor($r('app.color.line_color')) // 设置线条背景颜色
    }

    /**
     * 为 Text 组件扩展蓝色文本样式。
     * 定义了字体颜色、大小和粗细。
     */
    @Extend(Text)
    function blueTextStyle() {
      .fontColor($r('app.color.login_blue_text_color')) // 设置字体颜色为蓝色
        .fontSize($r('app.float.small_text_size')) // 设置字体大小
        .fontWeight(FontWeight.Medium) // 设置字体粗细为中等
    }


