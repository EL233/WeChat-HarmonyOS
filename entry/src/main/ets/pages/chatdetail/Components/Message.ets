import {MessageInfo,MessageInfoModel} from '../../../models/message';
import {currentUser} from '../../../models/user';

@Preview
@Component
export  struct Message{
  @Prop
  @Require
  currentMessage:MessageInfoModel = new MessageInfoModel({}as MessageInfo);

  @State
  showPopup:boolean = false;

  delMessage:(messageId:string)=>void = ()=>{};
  isSelf():boolean{
    return currentUser.user_id === this.currentMessage.sendUser.user_id;
  }
  @Builder
  build() {
    Row(){
      Image(this.currentMessage.sendUser.avatar)
        .width(40)
        .height(40)
        .borderRadius(6);

      Row(){
        Column(){
          Text(this.currentMessage.messageContent)
            .backgroundColor(this.isSelf()?$r('app.color.second_primary'):$r('app.color.white'))
            .fontColor($r('app.color.text_primary'))
            .padding(10)
            .lineHeight(24)
            .margin({
              left:10,
              right:10,
            })
            .borderRadius(5);
        }
        .gesture(
          LongPressGesture().onAction(event =>{
            this.showPopup = true;
          })
        );
      }
      .layoutWeight(6)
      .justifyContent(this.isSelf()?FlexAlign.End:FlexAlign.Start);
      Text().layoutWeight(1);
    }
    .width('100%')
    .padding({
      left:20,
      right:20,
    })
    .alignItems(VerticalAlign.Top)
    .direction(this.isSelf()?Direction.Rtl : Direction.Ltr);
  }
}