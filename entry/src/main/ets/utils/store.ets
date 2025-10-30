import { Context } from '@kit.AbilityKit';
import preferences from '@ohos.data.preferences';
import { MessageInfoModel } from '../models/message';
import { DefaultUserList } from '../models/user';
import emitter from '@ohos.events.emitter';
import { JSON } from '@kit.ArkTS';

export class StoreClass {
  static context: Context;
  static wechat_key: string = "WECHAT_CHAT";

  // 初始化方法（修正方法名和实现）
  static init(context: Context) {
    StoreClass.context = context;
  }

  static getUserStore(userId: string) {
    return preferences.getPreferencesSync(StoreClass.context, { name: `${StoreClass.wechat_key}_${userId}` });
  }

  static async addChatMessage(userId: string, message: MessageInfoModel) {
    const store = StoreClass.getUserStore(userId);
    store.putSync(message.id, JSON.stringify(message));
    emitter.emit(StoreClass.wechat_key);
    await store.flush();
  }

  static getChatMessage(userId: string) {
    const store = StoreClass.getUserStore(userId);
    const all = store.getAllSync() as object;
    if (all) {
      const list = Object.values(all).map((item: string) => JSON.parse(item) as MessageInfoModel);
      list.sort((a, b) => a.sendTime - b.sendTime);
      return list;
    }
    return [];
  }

  static async removeChatMessage(userId: string, messageId: string) {
    const store = StoreClass.getUserStore(userId);
    store.deleteSync(messageId);
    emitter.emit(StoreClass.wechat_key);
    await store.flush();
  }

  static async removeChatAllMessage(userId: string) {
    preferences.deletePreferences(StoreClass.context, { name: `${StoreClass.wechat_key}_${userId}` });
    emitter.emit(StoreClass.wechat_key);
  }

  static getAllChatLastMessage() {
    const lastList: MessageInfoModel[] = [];
    DefaultUserList.forEach(user => {
      const chatList = StoreClass.getChatMessage(user.user_id);

      if (chatList.length) {
        lastList.push(chatList[chatList.length - 1]);
      }
    });
    lastList.sort((a, b) => a.sendTime - b.sendTime);
    return lastList;
  }
}
