type Color = number | string;
export class CalcVO {
  text: string;
  textColor: Color;
  bgColor: Color;

  constructor(text: string, textColor: Color = Color.Black, bgColor: Color = '#f5f5f5') {
    this.text = text;
    this.textColor = textColor;
    this.bgColor = bgColor;
  }
}