import {CalcVO} from './model/CalcVO'
import {CalculatorUtil} from './util/CalculatorUtil'

@Entry
@Component
export struct Calculator {
  @Consume('NavPathStack') pathStack: NavPathStack;
  private constructors: CalcVO[] = [
    new CalcVO('C'), new CalcVO('←'), new CalcVO('÷'),
    new CalcVO('×'), new CalcVO('7'), new CalcVO('8'),
    new CalcVO('9'), new CalcVO('-'), new CalcVO('4'),
    new CalcVO('5'), new CalcVO('6'), new CalcVO('+'),
    new CalcVO('1'), new CalcVO('2'), new CalcVO('3'),
    new CalcVO('=', Color.White, Color.Green),
    new CalcVO('%'),
    new CalcVO('0', Color.White, '#ffA500'),
    new CalcVO('.')
  ]
  @State calcInputValue: string = ''
  calcButtonOnClick = (text: string) => {
    switch (text) {
      case 'C':
        this.calcInputValue = "";
        break;
      case '←':
        if (this.calcInputValue.length > 0) {
          this.calcInputValue = this.calcInputValue.substring(0, this.calcInputValue.length - 1);
        }
        break;
      case '=':
        console.log(this.calcInputValue);
        this.calcInputValue = CalculatorUtil.calculate(this.calcInputValue);
        break;
      default:
        this.calcInputValue += text;
        break;
    }
  }

  @Builder
  gridItemBuilder(obj: CalcVO) {
    GridItem() {
      Button(obj.text)
        .buttonTextStyle(obj.textColor, obj.bgColor)
        .onClick(() => this.calcButtonOnClick(obj.text))
    }
    .rowStart(obj.text === '=' ? 4 : null)
    .rowEnd(obj.text === '=' ? 5 : null)

    //.columnStart(obj.text === '0' ? 0 : null)
    //.columnEnd(obj.text === '0' ? 1 : null)
  }

  build() {
    NavDestination() {
      Column() {
        Grid() {
          GridItem() {
            Text(this.calcInputValue.length == 0 ? '0' : this.calcInputValue)
              .screenTextStyle()
          }.columnStart(0).columnEnd(3)

          ForEach(this.constructors, (obj: CalcVO) => this.gridItemBuilder(obj))
        }
        .gridStyle()
        .rowsTemplate('1fr 1fr 1fr 1fr 1fr 1fr')
        .columnsTemplate('1fr 1fr 1fr 1fr')
      }.width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
    }
    .onBackPressed(() => {
      this.pathStack.pop();
      return true;
    })
  }
}

@Extend(Text) function screenTextStyle() {
  .backgroundColor('#bac8d3')
  .height('100%')
  .width('100%')
  .textAlign(TextAlign.End)
  .padding(10)
  .borderRadius(10)
  .borderWidth(1)
  .fontSize(40)
  .fontWeight(FontWeight.Bold)
}

@Extend(Button) function buttonTextStyle(_textColor:number|string, _bgColor:number|string) {
  .height('100%')
  .width('100%')
  //.textAlign(TextAlign.Center)
  .padding(10)
  .borderRadius(10)
  .borderWidth(1)
  .fontSize(25)
}

@Extend(Grid) function gridStyle() {
  .width(320)
  .height(480)
  .borderRadius(10)
  .borderWidth(1)
  .padding(10)
  .rowsGap(10)
  .columnsGap(10)
}