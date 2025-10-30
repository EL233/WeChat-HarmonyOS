import {router} from '@kit.ArkUI';
import {MessageInfo,MessageInfoModel}from '../../models/message';
import {currentUser,UserInfo}from '../../models/user';
import BottomInputs from './Components/BottomInputs';
import {Message}from './Components/Message';
import {StoreClass} from '../../utils/store';
import {requestMessage} from '../../utils/request';

@Entry
@Component
struct  ChatDetail {
  @State
  talker: UserInfo = {} as UserInfo;
  @State
  messageList: MessageInfoModel[] = [];
  @State
  talkingInputIng: boolean = false;
  scroller: Scroller = new Scroller();

  aboutToAppear(): void {
    this.talker = router.getParams() as UserInfo;
    if (this.talker && this.talker.user_id) {
      this.messageList = StoreClass.getChatMessage(this.talker.user_id);
    }
  }

  delMessage(messageId: string) {
    let index = this.messageList.findIndex(item => item.id === messageId);
    this.messageList.splice(index, 1);
  }

  build() {
    Column() {
      RelativeContainer() {
        Image($r('app.media.ic_public_arrow_left'))
          .width(30)
          .height(30)
          .alignRules({
            center: { anchor: '__container__', align: VerticalAlign.Center },
          })
          .margin({ left: 10 })
          .onClick(() => {
            router.back();
          });
        Text(this.talkingInputIng ? '对方正在输入...' : this.talker.username)
          .id('ChatDetailHelloWorld')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .alignRules({
            middle: { anchor: '__container__', align: HorizontalAlign.Center },
            center: { anchor: '__container__', align: VerticalAlign.Center }
          });
      }
      .height(50)
      .width('100%')

      List({ space: 20, scroller: this.scroller }) {
        ForEach(this.messageList, (item: MessageInfoModel) => {
          ListItem() {
            Message({
              currentMessage: item,
              delMessage: (messageId) => {
                this.delMessage(messageId);
              },
            });
          }
        });
      }
      .backgroundColor($r('app.color.back_color'))
      .layoutWeight(1)
      .width('100%')
      .padding({
        top: 10,
        bottom: 10,
      });

      BottomInputs({
        talker: this.talker,
        sendTextMessage: (content: string) => {
          this.sendTextMessage(content);
        },
      });
    }
    .height('100%')
    .width('100%')
  }

  async sendTextMessage(content: string) {
    let message = new MessageInfoModel({
      messageContent: content,
      connectUser: this.talker,
      sendUser: currentUser
    } as MessageInfo);

    this.messageList.push(message);
    await StoreClass.addChatMessage(this.talker.user_id, message);
    this.scroller.scrollEdge(Edge.Bottom);
    this.getResponseMessage(content)
  }

  async getResponseMessage(content: string) {
    this.talkingInputIng = true;
    const result = await requestMessage(content);

    let message = new MessageInfoModel({
      sendUser: this.talker,
      messageContent: result.data?.info?.text,
      connectUser: currentUser,
    } as MessageInfo);

    this.messageList.push(message);

    await StoreClass.addChatMessage(this.talker.user_id, message);
    this.scroller.scrollEdge(Edge.Bottom);
    this.talkingInputIng = false;
  }
}