import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { BusinessError } from '@kit.BasicServicesKit';
import Logger from '../component/Logger';
import { JSON } from '@kit.ArkTS';

// 存储选中的图片 URI 列表
let uris: Array<string> = [];

/**
 * 打开系统相册选择一张图片并返回其 URI
 * @returns Promise<string> - 返回选中图片的 URI
 */
export async function photoPickerGetUri(): Promise<string> {
  try {
    // 创建图片选择选项
    let photoSelectOptions = new photoAccessHelper.PhotoSelectOptions();
    photoSelectOptions.MIMEType = photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE;
    photoSelectOptions.maxSelectNumber = 1;
    // 创建图片选择器实例
    let photoPicker = new photoAccessHelper.PhotoViewPicker();

    // 调用相册选择方法
    await photoPicker.select(photoSelectOptions).then((PhotosSelectResult:photoAccessHelper.PhotoSelectResult)=> {
      Logger.info('PhotoViewPicker.select successfully, PhotoSelectResult uri: ' + JSON.stringify(PhotosSelectResult));

      // 更新全局 uris 数组
      uris = PhotosSelectResult.photoUris;
    }).catch((err: BusinessError)=> {
      Logger.error('PhotoViewPicker.select failed with err: ' + JSON.stringify(err));
    });

  }catch (error) {
    let err = error as BusinessError;
    Logger.error('PhotoViewPicker failed with err: ' + err.message);
  }
  // 返回第一个图片 URI（如果存在）
  return uris[0].toString() ;
}
