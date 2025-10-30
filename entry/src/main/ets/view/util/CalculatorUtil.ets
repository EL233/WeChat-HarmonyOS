export class  CalculatorUtil {
  public static calculate(input: string): string {
    input = input.replace(RegExp(`(((\\d*\\.\\d*)|(\\d+))%)`, 'g'), s => String(Number(s.replace(/%/, '')) / 100))
    let spiltIndex = [0]
    for (let i = 1, n = input.length; i < n; i++) {
      if (input[i].match(RegExp('(\\+|-|×|÷)')) != null) {
        spiltIndex.push(i)
        spiltIndex.push(i + 1)
        i++
      }
    }
    spiltIndex.push(input.length)
    let split: string[] = []
    for (let i = 0, n = spiltIndex.length - 1; i < n; i++) {
      split.push(input.substring(spiltIndex[i], spiltIndex[i+1]))
    }
    return CalculatorUtil.recursiveCompute(split)[0]
  }

  private static recursiveCompute(split: string[]): string[] {
    let symbolIndex: number = -1
    for (let i = 0, n = split.length; i < n; i++) {
      if (split[i].match(RegExp('^(×|÷)$')) != null) {
        symbolIndex = i
        break
      }
    }
    if(symbolIndex== -1) {
      for (let i = 0, n = split.length; i < n; i++) {
        if (split[i].match(RegExp('^(\\+|-)$')) != null) {
          symbolIndex = i
          break
        }
      }
    }


    if(symbolIndex == -1){
      return split
    }

    else{
      let num1 = +parseFloat(split[symbolIndex-1])
      let symbol: string = split[symbolIndex]
      let num2 = +parseFloat(split[symbolIndex+1])
      let result = 0
      switch (symbol) {
        case '+':
          result =num1+num2
          break
        case '-':
          result =num1-num2
          break
        case '×':
          result =num1*num2
          break
        case '÷':
          result =num1/num2
          break
      }
      split = split.slice(0, symbolIndex - 1).concat(`${result}`).concat(split.slice(symbolIndex + 2))
      return CalculatorUtil.recursiveCompute(split)
    }
  }
}