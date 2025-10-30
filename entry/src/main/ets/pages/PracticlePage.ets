import { PracticeStatus } from '../enums/PracticeStatus'
import { Question, getRandomQuestions } from '../models/Question'
import { OptionStatus } from '../enums/OptionStatus'
import { AnswerStatus } from '../enums/AnswerStatus'
import { promptAction } from '@kit.ArkUI'
import { convertMillisecondsToTime } from '../utils/DateUtil'

@Entry
@Component
export struct PracticlePage {
  @Consume('NavPathStack') pathStack: NavPathStack;
  timerController: TextTimerController = new TextTimerController()
  @State practiceStatus: PracticeStatus = PracticeStatus.Stopped
  @State totalCount: number = 10
  @State questions: Question[] = getRandomQuestions(this.totalCount)
  @State currentIndex: number = 0
  @State answerStatus: AnswerStatus = AnswerStatus.Answering
  @State selectedOption: string = ''
  @State answeredCount: number = 0
  @State rightCount: number = 0
  @State timeUsed: number = 0

  aboutToAppear() {
    console.info('触发答题 aboutToAppear 周期')
  }

  // 初始化弹窗控制器
  dialogController: CustomDialogController = new CustomDialogController({
    builder: ResultDialog({
      resetPractice: () => {
        this.questions = getRandomQuestions(this.totalCount)
        this.currentIndex = 0
        this.answeredCount = 0
        this.rightCount = 0
        this.timeUsed = 0
        this.timerController.reset()
        this.answerStatus = AnswerStatus.Answering
      },
      startPractice: () => {
        this.practiceStatus = PracticeStatus.Running
        this.timerController.start()
      },
      timeUsed: this.timeUsed,
      answeredCount: this.answeredCount,
      rightCount: this.rightCount
    })
  })

  build() {
    NavDestination() {
      Column() {
        // 1. 统计面板区域
        Column() {
          StateItem({ icon: $r('app.media.ic_accuracy'), name: '准确率' }) {
            Text((this.answeredCount === 0 ? 0 : this.rightCount / this.answeredCount * 100).toFixed() + '%')
              .width(100)
              .textAlign(TextAlign.Center)
          }

          StateItem({ icon: $r('app.media.ic_progress'), name: '进度' }) {
            Progress({ value: this.answeredCount, total: this.totalCount })
              .width(100)
          }

          StateItem({ icon: $r('app.media.ic_count'), name: '个数' }) {
            Button(this.totalCount.toString())
              .width(100)
              .height(25)
              .backgroundColor('#EBEBEB')
              .fontColor(Color.Black)
              .enabled(this.practiceStatus === PracticeStatus.Stopped)
              .onClick(() => {
                TextPickerDialog.show({
                  range: ['5', '10', '15', '20'],
                  value: this.totalCount.toString(),
                  onAccept: (result) => {
                    const value = Array.isArray(result.value) ? result.value[0] : result.value
                    this.totalCount = parseInt(value)
                    this.questions = getRandomQuestions(this.totalCount)
                  }
                })
              })
          }

          StateItem({ icon: $r('app.media.ic_timer'), name: '用时' }) {
            TextTimer({ controller: this.timerController })
              .onTimer((utc, elapsedTime) => {
                this.timeUsed = elapsedTime * 10
              })
          }
        }.stateGgStyle().backgroundColor(Color.White)

        // 2. 单词展示区域
        Column() {
          Text(this.questions[this.currentIndex].word).wordStyle()
          Text(this.questions[this.currentIndex].sentence).sentenceStyle()
        }.stateGgStyle()

        // 3. 选项按钮区域
        Column({ space: 10 }) {
          ForEach(this.questions[this.currentIndex].options, (option: string) => {
            optionButtonItem({
              option: option,
              answer: this.questions[this.currentIndex].answer,
              selectedOption: this.selectedOption,
              answerStatus: this.answerStatus
            })
              .onClick(() => {
                if (this.practiceStatus !== PracticeStatus.Running) {
                  promptAction.showToast({ message: '请先开始测试' })
                  return
                }

                this.selectedOption = option
                this.answerStatus = AnswerStatus.Answered
                this.answeredCount++

                if (option === this.questions[this.currentIndex].answer) {
                  this.rightCount++
                }

                if (this.currentIndex < this.questions.length - 1) {
                  setTimeout(() => {
                    this.currentIndex++
                    this.answerStatus = AnswerStatus.Answering
                    this.selectedOption = ''
                  }, 500)
                } else {
                  this.timerController.pause()
                  this.practiceStatus = PracticeStatus.Stopped
                  this.dialogController.open()
                }
              })
          }, (option: string) => this.questions[this.currentIndex].word + '_' + option)
        }.stateGgStyle()

        // 4. 控制按钮区域
        Column() {
          Text(`${PracticeStatus[this.practiceStatus]}`)

          Row({ space: 40 }) {
            Button('结束测试')
              .controlButtonStyle({
                bg: Color.White,
                border: Color.Black,
                font: this.practiceStatus === PracticeStatus.Stopped ? Color.Gray : Color.Black
              })
              .onClick(() => {
                this.timerController.pause()
                this.practiceStatus = PracticeStatus.Stopped
                this.dialogController.open()
              })

            Button(this.practiceStatus === PracticeStatus.Running ? '暂停测试' : '开始测试')
              .controlButtonStyle({
                bg: this.practiceStatus === PracticeStatus.Running ? '#555555' : Color.Black,
                border: this.practiceStatus === PracticeStatus.Running ? '#555555' : Color.Black,
                font: Color.White
              })
              .onClick(() => {
                if (this.practiceStatus === PracticeStatus.Running) {
                  this.timerController.pause()
                  this.practiceStatus = PracticeStatus.Paused
                } else {
                  this.timerController.start()
                  this.practiceStatus = PracticeStatus.Running
                }
              })
          }
        }.stateGgStyle()
      }.PracticleBgStyle()
    }

    .onBackPressed(() => {
      this.pathStack.pop();
      return true;
    })
    .backgroundColor('#F1F3F5')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}

// 样式复用：统计面板、单词展示、选项按钮、控制按钮区域的通用样式
@Styles
function stateGgStyle() {
  .width('90%')
  .border({ width: 1 })
  .borderRadius(10)
  .padding(20)
}

// 页面背景样式扩展
@Extend(Column)
function PracticleBgStyle() {
  .width('100%')
  .height('100%')
  .backgroundImage($r('app.media.img_practice_bg'))
  .backgroundImageSize({ width: '100%', height: '100%' })
  .justifyContent(FlexAlign.SpaceEvenly)
}

// 占位 Builder 函数
@Builder
function MyBuilderFunction(): void {}

/**
 * 自定义组件：统计项
 */
@Component
export struct StateItem {
  icon: Resource = $r('app.media.img_post')
  name: string = '准确率'
  @BuilderParam statComp: () => void = MyBuilderFunction

  build() {
    Row() {
      Image(this.icon).width(14).height(14)
      Text(this.name).margin({ left: 10 })
      Blank()
      this.statComp()
    }
    .width('100%')
    .height(30)
  }
}

/**
 * 自定义组件：选项按钮
 */
@Component
struct optionButtonItem {
  option: string = '学校'
  answer: string = '学校'
  @State optionStatus: OptionStatus = OptionStatus.Default
  @Prop selectedOption: string
  @Prop @Watch('onAnswerStatusChange') answerStatus: AnswerStatus

  onAnswerStatusChange() {
    if (this.option === this.answer) {
      this.optionStatus = OptionStatus.Right
    } else {
      this.optionStatus = this.option === this.selectedOption ? OptionStatus.Wrong : OptionStatus.Default
    }
  }

  getBgColor(): ResourceColor {
    switch (this.optionStatus) {
      case OptionStatus.Right:
        return '#1DBF7B'
      case OptionStatus.Wrong:
        return '#FA635F'
      default:
        return Color.White
    }
  }

  build() {
    Stack() {
      Button(this.option)
        .optionButtonStyle({
          bg: this.getBgColor(),
          font: this.optionStatus === OptionStatus.Default ? Color.Black : Color.White
        })

      if (this.optionStatus === OptionStatus.Right) {
        Image($r('app.media.ic_right')).width(22).height(22).offset({ x: 10 })
      } else if (this.optionStatus === OptionStatus.Wrong) {
        Image($r('app.media.ic_wrong')).width(22).height(22).offset({ x: 10 })
      }
    }.alignContent(Alignment.Start)
  }
}

interface optionButtonClass {
  bg: ResourceColor
  font: ResourceColor
}

// 选项按钮样式扩展
@Extend(Button)
function optionButtonStyle(color: optionButtonClass) {
  .width(240)
  .height(48)
  .fontSize(16)
  .type(ButtonType.Normal)
  .borderRadius(8)
  .backgroundColor(color.bg)
  .fontColor(color.font)
  .border({ width: 1, color: Color.White, radius: 10 })
}

// 单词样式
@Extend(Text)
function wordStyle() {
  .fontSize(40)
  .fontWeight(FontWeight.Bold)
}

// 例句样式
@Extend(Text)
function sentenceStyle() {
  .width(300)
  .fontSize(16)
  .height(40)
  .fontColor('#9BA1A5')
  .fontWeight(FontWeight.Medium)
  .width('80%')
  .textAlign(TextAlign.Center)
}

// 控制按钮样式接口
interface ColorClass {
  bg: ResourceColor
  border: ResourceColor
  font: ResourceColor
}

// 控制按钮样式扩展
@Extend(Button)
function controlButtonStyle(color: ColorClass) {
  .borderWidth(1)
  .backgroundColor(color.bg)
  .fontColor(color.font)
  .borderColor(color.border)
}

// 占位 Builder 函数
@Builder
function MyResetPractice(): void {}

@Builder
function MyStartPractice(): void {}

/**
 * 自定义弹窗组件：显示答题结果
 */
@CustomDialog
struct ResultDialog {
  timerController: TextTimerController = new TextTimerController()
  controller: CustomDialogController = new CustomDialogController({ builder: ResultDialog })
  resetPractice: () => void = MyResetPractice
  startPractice: () => void = MyStartPractice
  timeUsed: number = 0
  answeredCount: number = 0
  rightCount: number = 0
  @StorageProp('token') token: string = ''
  @StorageLink('currentTabIndex') currentTabIndex: number = 0

  build() {
    Column({ space: 10 }) {
      Image($r('app.media.ic_close'))
        .width(25)
        .height(25)
        .alignSelf(ItemAlign.End)
        .backgroundColor(Color.Gray)
        .onClick(() => {
          this.controller.close()
          this.resetPractice()
        })

      Column({ space: 10 }) {
        Image($r('app.media.img_post')).width('100%').borderRadius(10)

        StateItem({ icon: $r('app.media.ic_timer'), name: '用时' }) {
          Text(convertMillisecondsToTime(this.timeUsed))
            .width(100)
            .textAlign(TextAlign.Center)
        }

        StateItem({ icon: $r('app.media.ic_accuracy'), name: '准确率' }) {
          Text((this.answeredCount === 0 ? 0 : this.rightCount / this.answeredCount * 100).toFixed() + '%')
            .width(100)
            .textAlign(TextAlign.Center)
        }

        StateItem({ icon: $r('app.media.ic_count'), name: '个数' }) {
          Text(this.answeredCount.toString())
            .width(100)
            .textAlign(TextAlign.Center)
        }
        Divider()
        Row({ space: 20 }) {
          Button('再来一局')
            .controlButtonStyle({ bg: Color.White, border: Color.Black, font: Color.Black })
            .onClick(() => {
              this.controller.close()
              this.resetPractice()
              this.startPractice()
            })

          Button(this.token ? '立即打卡' : '登陆打卡')
            .controlButtonStyle({
              bg: Color.Black,
              border: Color.Black,
              font: Color.White
            })
            .width('100%')
            .onClick(() => {
              if (!this.token) {
                promptAction.showToast({ message: '请先登录' })
              } else {
                promptAction.showToast({ message: '打卡成功' })
              }
            })
        }
        .padding({ top: 20, left: 10, right: 10, bottom: 20 })
      }
    }
  }
}
