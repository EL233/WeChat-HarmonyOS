import { UserInfo } from "./user";
import { util } from "@kit.ArkTS";

export  enum MessageTypeEnum{
  TEXT,
  IMAGE,
  AUDIO,
  VIDEO,
  LOCATION,
  LINK,
}

export interface MessageInfo{
  id:string;
  sendUser:UserInfo;
  connectUser:UserInfo;
  messageContent:string;
  sendTime:number;
  messageType:MessageTypeEnum;
  sourceFilePath:string;
  sourceDuration:number;
}

export class MessageInfoModel implements MessageInfo{
  id: string = '';
  sendUser: UserInfo = {}as UserInfo;
  connectUser: UserInfo = {}as UserInfo;
  messageContent: string = '';
  sendTime: number = 0;
  messageType: MessageTypeEnum = MessageTypeEnum.TEXT;
  sourceFilePath: string ='';
  sourceDuration: number = 0;

  constructor(model:MessageInfo) {
    this.id = model.id || util.generateRandomUUID();
    this.sendUser = model.sendUser;
    this.connectUser =model.connectUser;
    this.messageContent = model.messageContent;
    this.sendTime = model.sendTime || Date.now();
    this.messageType=model.messageType||MessageTypeEnum.TEXT;
    this.sourceFilePath = model.sourceFilePath;
    this.sourceDuration= model.sourceDuration;
  }
}