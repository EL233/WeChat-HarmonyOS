import display from '@ohos.display';
import {UserInfo} from '../../../models/user';
@Preview
@Component
struct BottomInputs{
  @State
  showVoice:boolean=false;
  @State
  content:string="";
  sendTextMessage:(content:string)=>void=()=>{}

  @State
  showVoiceCom:boolean=false;
  @Provide
  screenWidth:number = 0;
  screenHeight:number = 0;
  tempAudioPath:string ="";
  duration:number = 0;
  timer:number= -1;

  @Require
  @Prop
  talker:UserInfo;
  aboutToAppear(): void {
    this.screenWidth = px2vp(display.getDefaultDisplaySync().width);
    this.screenHeight = px2vp(display.getDefaultDisplaySync().height);
  }
  aboutToDisappear(): void {}

  build() {
    Column(){
      Row({space:10}){
        Image(this.showVoice?$r('app.media.ic_public_keyboard'):$r('app.media.ic_public_sound'))
          .width(25)
          .height(25)
          .onClick(()=>{
            this.showVoice = !this.showVoice;
          });

        if (this.showVoice){
          Button("按住 说话",{type:ButtonType.Normal})
            .height(35)
            .layoutWeight(1)
            .borderColor(Color.White)
            .fontColor($r('app.color.text_primary'))
            .align(Alignment.Center);
        }else {
          TextInput({text:$$this.content})
            .height(35)
            .layoutWeight(1)
            .borderRadius(2)
            .backgroundColor(Color.White)
            .focusable(true)
            .defaultFocus(true)
            .id("input")
            .onSubmit(() => {
              if (this.content) {
                this.sendTextMessage(this.content)
                this.content = ""
                focusControl.requestFocus("input")
              }
            })
        }
        Image($r('app.media.ic_public_add_norm'))
          .width(25)
          .height(25)
      }
      .padding({
        left:10,
        right:10,
      })
      .height(60)
      .width('100%');
    }
    .backgroundColor($r('app.color.second_back_color'));
  }
}
export default BottomInputs;