// 导入日志记录模块，用于性能分析和调试。
import { hilog } from '@kit.PerformanceAnalysisKit';
// 导入提示操作和组件内容模块，用于创建对话框和弹窗。
import { promptAction, ComponentContent } from '@kit.ArkUI';
// 导入文本输入组件，用于创建可编辑的文本输入框。
import TextInputComponent from './component/TextInputComponent';
// 导入通用文本组件，用于显示普通文本内容。
import TextCommonComponent from './component/TextCommonComponent';
// 导入通用工具模块，提供常用的功能函数。
import CommonUtils from './util/CommonUtils';
// 导入提示操作类，用于创建和管理对话框。
import PromptActionClass from './component/Dialog';
import { photoPickerGetUri } from './util/PictureSavingUtil';

// 定义兴趣项的数据结构，包含标签和是否选中状态。
class HobbyItem {
  label?: string; // 兴趣标签
  isChecked?: boolean; // 是否选中
}

// 定义参数类，用于传递兴趣项列表。
class Params {
  hobbyItems: HobbyItem[] = []; // 兴趣项列表

  constructor(hobbyItems: HobbyItem[]) {
    this.hobbyItems = hobbyItems; // 初始化兴趣项列表
  }
}

// 使用 @Extend 装饰器扩展 Button 组件，定义按钮样式。
@Extend(Button)
function dialogButtonStyle() {
  .fontSize(16)
  .fontColor('#0A59F7')
  .layoutWeight(1)
  .backgroundColor(Color.White)
  .width('100%')
  .height(40)
}

// 设置兴趣值函数，将选中的兴趣项转换为字符串。
function setHobbiesValue(hobbyItems: HobbyItem[]): string {
  if (CommonUtils.isEmptyArr(hobbyItems)) { // 如果兴趣项列表为空
    hilog.info(0xFF00, 'PersonalInformation', '%{public}s', 'hobbyItems length is 0'); // 记录日志
    return '';
  }

  let hobbiesText: string = '';
  // 过滤选中的兴趣项，并将其标签连接成字符串
  hobbiesText = hobbyItems.filter((isCheckItem: HobbyItem) => isCheckItem?.isChecked)
    .map<string>((checkedItem: HobbyItem) => checkedItem.label!)
    .join('，'); // 用逗号连接
  return hobbiesText;
}

// 使用 @Builder 装饰器定义构建器函数，用于构建兴趣项列表。
@Builder
function buildHobbyItems(params: Params) {
  Column() {
    // 显示兴趣和爱好的标题文本
    Text($r('app.string.hobbies_and_interests'))
      .fontSize(20)
      .opacity(0.9)
      .lineHeight(28)
      .fontWeight(700)
      .alignSelf(ItemAlign.Start)
      .margin({ left: 24 })

    // 使用 List 组件创建列表
    List() {
      // 遍历兴趣项列表
      ForEach(params.hobbyItems, (itemHobby: HobbyItem) => {
        ListItem() {
          Row() {
            // 显示兴趣项标签文本
            Text(itemHobby.label)
              .fontSize(16)
              .opacity(0.9)
              .layoutWeight(1)
              .textAlign(TextAlign.Start)
              .fontWeight(500)
              .margin({ left: 24 })

            // 创建复选框控件
            Toggle({ type: ToggleType.Checkbox, isOn: false })
              .onChange((isCheck: boolean) => {
                itemHobby.isChecked = isCheck; // 当复选框状态改变时，更新兴趣项的选中状态
              })
              .width(20)
              .height(20)
              .margin({ right: 24 })
          }
          .height(22)
          .margin({
            top: 13,
            bottom: 13
          })
        }
      }, (itemHobby: HobbyItem) => JSON.stringify(itemHobby.label))
    }
    .margin({top:14, bottom:8})
    .divider({
      strokeWidth: 0.5,
      color: '#0D182431'
    })
    .listDirection(Axis.Vertical)
    .edgeEffect(EdgeEffect.None)
    .width('100%')
    .height(242)

    // 使用 Row 组件创建水平布局，包含取消和确认按钮
    Row() {
      // 创建取消按钮
      Button($r('app.string.cancel'))
        .dialogButtonStyle()
        .onClick(() => {
          PromptActionClass.closeDialog(); // 点击时关闭对话框
        })

      // 创建空白占位符，用于分隔按钮
      Blank()
        .backgroundColor('#F2F2F2')
        .width(1)
        .opacity(1)
        .height(25)
        .margin({ left: 8, right: 8 })

      // 创建确认按钮
      Button($r('app.string.confirm'))
        .dialogButtonStyle()
        .onClick(() => {
          PromptActionClass.closeDialog(); // 点击时关闭对话框
          let text = setHobbiesValue(params.hobbyItems); // 获取选中的兴趣项文本
          AppStorage.setOrCreate('Hobbies', text); // 保存兴趣项到存储
          AppStorage.setOrCreate('isEdit', true); // 设置编辑状态为已编辑
        })
    }
    .padding({
      left: 16,
      right: 16
    })
    .width('93.3%')
    .padding({
      top: 14,
      bottom: 16
    })
    .borderRadius(32)
    .backgroundColor(Color.White)
  }
  .width('100%')
}

/**
 * 使用 @Component 装饰器定义个人资料组件。
 */
@Component
export struct PersonalInformation {
  @StorageLink('nikeName') nikeName: string = ''; // 从存储链接昵称，默认为空字符串
  @StorageLink('email') email: string = ''; // 从存储链接邮箱，默认为空字符串
  @StorageLink('birthDate') birthDate: string = ''; // 从存储链接出生日期，默认为空字符串
  @StorageLink('sex') sex: ResourceStr = $r('app.string.male'); // 从存储链接性别，默认为男性
  @StorageLink('Hobbies') hobbies: string = ''; // 从存储链接兴趣，默认为空字符串
  @StorageLink('selectTime') selectTime: Date = new Date('2000-12-25T08:30:00'); // 默认时间
  @State hobbyItems: HobbyItem[] = []; // 兴趣项列表状态
  @StorageLink('select') select: number = 0; // 选择索引默认为 0
  @StorageLink('isEdit') isEdit: boolean = false; // 编辑状态默认为未编辑
  @State customPopup: boolean = false; // 自定义弹窗状态
  @State isSaved: boolean = false; // 是否已保存状态
  @Consume('NavPathStack') pathStack: NavPathStack; // 消费导航路径栈

  private sexArray: Resource = $r('app.strarray.sex_array'); // 性别数组资源
  private currentDate: string = ''; // 当前日期字符串
  private ctx: UIContext = this.getUIContext(); // 获取 UI 上下文
  @StorageLink('picture') picture: string = ''; // 头像图片地址
  @StorageLink('flag') flag: boolean = false; // 图片标志

  private contentNode: ComponentContent<object> =
    new ComponentContent(this.ctx, wrapBuilder(buildHobbyItems), new Params(this.hobbyItems));

  /**
   * 弹窗构建器，用于创建保存提示弹窗
   */
  @Builder
  PopupBuilder() {
    Row({ space: 2 }) {
      Text($r('app.string.save'))
        .fontSize(16)
        .opacity(0.9)
        .onClick(() => {
          this.isSaved = true;
          this.customPopup = false;
          AppStorage.setOrCreate('isEdit', false);
          promptAction.showToast({
            message: $r('app.string.save_successfully'),
            duration: 2000
          });
          AppStorage.setOrCreate('nikeName', this.nikeName);
          AppStorage.setOrCreate('email', this.email);
          AppStorage.setOrCreate('birthDate', this.birthDate);
          AppStorage.setOrCreate('selectTime', this.selectTime);
          AppStorage.setOrCreate('sex', this.sex);
          AppStorage.setOrCreate('select', this.select);
          AppStorage.setOrCreate('hobbies', this.hobbies);
          AppStorage.setOrCreate('isEdit', false);
        })
    }
    .width(200)
    .height(50)
    .padding(16)
  }

  aboutToAppear() {
    PromptActionClass.setContext(this.ctx);
    PromptActionClass.setOptions({ alignment: DialogAlignment.Center });
    let date = new Date();
    let year = date.getFullYear();
    let month = date.getMonth() + 1;
    let day = date.getDate();
    this.currentDate = `${year}-${month}-${day}`;

    if (!this.birthDate) {
      this.birthDate = CommonUtils.getBirthDateValue(year, month, day);
    }

    let context = getContext(this);
    if (CommonUtils.isEmpty(context) || CommonUtils.isEmpty(context.resourceManager)) {
      hilog.info(0xFF00, 'PersonalInformation', '%{public}s', 'context or resourceManager is null');
      return;
    }
  }

  /**
   * 导航栏标题构建器
   */
  @Builder
  NavDestinationTitle() {
    Column() {
      Row() {
        Image($r('app.media.dot_grid'))
          .width(24)
          .height(24)
      }
          .width(40)
          .height(40)
          .borderRadius(36)
          .backgroundColor('#E9E9E9')
          .justifyContent(FlexAlign.Center)
          .onClick(() => {
            this.customPopup = !this.customPopup;
          })
      .bindPopup(this.customPopup,{ builder: this.PopupBuilder,placement: Placement.Bottom,onStateChange:(e) => {
        if (!e.isVisible) {
          this.customPopup = false;
        }
      }
      })
      }
      .alignItems(HorizontalAlign.End)
      .padding({ top: 8, right: 16 })
      .width('calc(100% - 56vp)')
    }


  build() {
    NavDestination() {
      Column() {
        Column({ space: 12 }) {
          Column() {
            if (!this.flag) {
              Image($r('app.media.account'))
                .width(56)
                .height(56)
                .objectFit(ImageFit.Contain)
            } else {
              Image(this.picture)
                .width('100%')
                .height('100%')
                .borderRadius(56)
            }
          }
                .width(56)
                .height(56)
                .borderRadius(56)
                .onClick(async () => {
                  await photoPickerGetUri().then(value => {
                    this.flag = true;
                    this.picture = value;
                  });
                })
                .justifyContent(FlexAlign.Center)
                .alignItems(HorizontalAlign.Center)
              Text($r('app.string.personalInformation'))
                .fontSize(17)
                .opacity(0.9)
            }
              .width('100%')
              .alignItems(HorizontalAlign.Center)

            Column() {
              // 昵称输入组件
              TextInputComponent({
                inputImage: $r('app.media.person'),
                text: this.nikeName,
                hintText: $r('app.string.nickname'),
              })
            }
              .margin({ top: 12 })

            // 出生日期选择组件
            TextCommonComponent({
              textImage: $r('app.media.calendar'),
              title: $r('app.string.date_of_birth'),
              content: this.birthDate,
              onItemClick: () => {
                this.getUIContext().showDatePickerDialog({
                  start: new Date('1925-1-1'),
                  end: new Date(this.currentDate),
                  selected: this.selectTime,
                  lunarSwitch: true,
                  showTime: false,
                  onDateAccept: (value: Date) => {
                    this.selectTime = value;
                    let birthDateArray = JSON.stringify(value).slice(1, 11).split('-');
                    let year = Number(birthDateArray[0]);
                    let month = Number(birthDateArray[1]);
                    let day = Number(birthDateArray[2]);
                    this.birthDate = CommonUtils.getBirthDateValue(year, month, day);
                    AppStorage.setOrCreate('isEdit', true);
                  }
                });
              }
            })

            // 性别选择组件
            TextCommonComponent({
              textImage: $r('app.media.person_2'),
              title: $r('app.string.sex'),
              content: this.sex,
              onItemClick: () => {
                this.getUIContext().showTextPickerDialog({
                  range: this.sexArray,
                  selected: this.select,
                  canLoop: false,
                  onAccept: (value: TextPickerResult) => {
                    this.select = value.index as number;
                    this.sex = value.value as string;
                    AppStorage.setOrCreate('isEdit', true);
                  },
                  onChange: (value: TextPickerResult) => {
                    this.select = value.index as number;
                  }
                });
              }
            })

            // 邮箱输入组件
            TextInputComponent({
              inputImage: $r('app.media.doc_plaintext_and_pencil'),
              text: this.email,
              hintText: $r('app.string.personal_email'),
            })

            // 兴趣选择组件
            TextCommonComponent({
              textImage: $r('app.media.heart'),
              title: $r('app.string.Hobbies_multiple_choices'),
              content: this.hobbies,
              onItemClick: () => {
                this.hobbyItems = [];
                let context = getContext(this);
                if (CommonUtils.isEmpty(context) || CommonUtils.isEmpty(context.resourceManager)) {
                  return;
                }
                let manager = context.resourceManager;
                manager.getStringArrayValue($r('app.strarray.hobbies_data').id, (error, hobbyArray) => {
                  if (!CommonUtils.isEmpty(error)) {
                    hilog.info(0xFF00, 'PersonalInformation', '%{public}s', 'error = ' + JSON.stringify(error));
                    return;
                  }
                  for (let hobbyItem of hobbyArray) {
                    let tmpHobbyItem = new HobbyItem();
                    tmpHobbyItem.label = hobbyItem;
                    tmpHobbyItem.isChecked = false;
                    this.hobbyItems.push(tmpHobbyItem);
                  }
                  this.contentNode =
                    new ComponentContent(this.ctx, wrapBuilder(buildHobbyItems), new Params(this.hobbyItems));
                  PromptActionClass.setContentNode(this.contentNode);
                  PromptActionClass.openDialog();
                  AppStorage.setOrCreate('isEdit', true);
                });
              }
            })
          }
          .padding(16)}
          .onBackPressed(() => {
            if (!this.isSaved && this.isEdit) {
              this.getUIContext().showAlertDialog({
                message: $r('app.string.tips'),
                autoCancel: true,
                alignment: DialogAlignment.Center,
                offset: { dx: 0, dy: -20 },
                gridCount: 4,
                buttons: [
                  {
                    value: $r('app.string.cancel'),
                    action: () => {}
                  },
                  {
                    value: $r('app.string.confirm'),
                    action: () => {
                      this.nikeName = '';
                      this.sex = $r('app.string.male');
                      this.birthDate = '';
                      this.email = '';
                      this.hobbies = '';
                      AppStorage.setOrCreate('isEdit', false);
                      this.pathStack.pop();
                    }
                  }
                ]
              });
              return true;
            }
            return false;
          })
    .title(this.NavDestinationTitle())
    .backgroundColor('#F1F3F5')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
