import { BusinessError } from '@kit.BasicServicesKit';
// 导入组件内容、提示操作和UI上下文模块，用于创建和管理自定义对话框。
import { ComponentContent, promptAction, UIContext } from '@kit.ArkUI';
// 导入日志记录模块，用于性能分析和调试。
import { hilog } from '@kit.PerformanceAnalysisKit';

/**
 * 定义提示操作类，用于管理自定义对话框的打开、关闭和更新。
 */
class PromptActionClass {
  private ctx: UIContext | undefined = undefined; // 定义UI上下文变量，默认为undefined
  private contentNode: ComponentContent<object> | undefined = undefined; // 定义组件内容节点变量，默认为undefined
  private options: promptAction.BaseDialogOptions | undefined = undefined; // 定义对话框选项变量，默认为undefined

  // 设置UI上下文
  setContext(context: UIContext) {
    this.ctx = context; // 将传入的上下文赋值给实例变量
  }

  // 设置组件内容节点
  setContentNode(node: ComponentContent<object>) {
    this.contentNode = node; // 将传入的节点赋值给实例变量
  }

  // 设置对话框选项
  setOptions(options: promptAction.BaseDialogOptions) {
    this.options = options; // 将传入的选项赋值给实例变量
  }

  // 打开自定义对话框
  openDialog() {
    if (this.contentNode !== null && this.contentNode !== undefined) {
      this.ctx?.getPromptAction()
        .openCustomDialog(this.contentNode, this.options)
        .then(() => {
          hilog.info(0xFF00, 'PersonalInformation', '%{public}s', 'OpenCustomDialog complete'); // 记录日志，对话框打开完成
        })
        .catch((error: BusinessError) => {
          let message = (error as BusinessError).message; // 获取错误消息
          let code = (error as BusinessError).code; // 获取错误代码
          hilog.error(0xFF00, 'PersonalInformation', '%{public}s',
            `OpenCustomDialog args error code is ${code}, message is ${message}`); // 记录错误日志
        });
    }
  }

  // 关闭自定义对话框
  closeDialog() {
    if (this.contentNode !== null && this.contentNode !== undefined) {
      this.ctx?.getPromptAction()
        .closeCustomDialog(this.contentNode)
        .then(() => {
          hilog.info(0xFF00, 'PersonalInformation', '%{public}s', 'CloseCustomDialog complete'); // 记录日志，对话框关闭完成
        })
        .catch((error: BusinessError) => {
          let message = (error as BusinessError).message; // 获取错误消息
          let code = (error as BusinessError).code; // 获取错误代码
          hilog.error(0xFF00, 'PersonalInformation', '%{public}s',
            `CloseCustomDialog args error code is ${code}, message is ${message}`); // 记录错误日志
        });
    }
  }

  // 更新自定义对话框
  updateDialog(options: object) {
    if (this.contentNode !== null && this.contentNode !== undefined) {
      this.ctx?.getPromptAction()
        .updateCustomDialog(this.contentNode, options)
        .then(() => {
          hilog.info(0xFF00, 'PersonalInformation', '%{public}s', 'UpdateCustomDialog complete'); // 记录日志，对话框更新完成
        })
        .catch((error: BusinessError) => {
          let message = (error as BusinessError).message; // 获取错误消息
          let code = (error as BusinessError).code; // 获取错误代码
          hilog.error(0xFF00, 'PersonalInformation', '%{public}s',
            `UpdateCustomDialog args error code is ${code}, message is ${message}`); // 记录错误日志
        });
    }
  }
}

// 导出默认的提示操作类实例
export default new PromptActionClass();
