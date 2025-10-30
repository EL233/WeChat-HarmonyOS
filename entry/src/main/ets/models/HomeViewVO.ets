import ItemData from '../models/ItemDataVO'
export class HomeViewVO {
  getSwiperImages(): Array<Resource> {
    // 定义并初始化轮播图图片资源数组
    let swiperImages: Resource[] = [
      $r('app.media.fig1'), // 引用 app.media.fig1 资源
      $r('app.media.fig2'), // 引用 app.media.fig2 资源
      $r('app.media.fig3'), // 引用 app.media.fig3 资源
      $r('app.media.fig4')// 引用 app.media.fig4 资源
    ];
    return swiperImages;
  }

  getFirstGridData(): Array<ItemData> {
    // 定义并初始化第一个网格的数据项数组
    let firstGridData: ItemData[] = [
      new ItemData($r('app.string.my_love'), $r('app.media.love'), 'love'),
      new ItemData($r('app.string.history_record'), $r('app.media.record'), 'record'),
      new ItemData($r('app.string.message'), $r('app.media.message'), 'message'),
      new ItemData($r('app.string.shopping_cart'), $r('app.media.shopping'), 'shopping'),
      new ItemData($r('app.string.my_goal'), $r('app.media.target'), 'target'),
      new ItemData($r('app.string.group'), $r('app.media.circle'), 'circle'),
      new ItemData($r('app.string.practicle'), $r('app.media.ic_logo'),'practicle'),
      new ItemData($r('app.string.calculator'), $r('app.media.calculator'), 'calculator')
    ];
    return firstGridData;
  }

  getSecondGridData(): Array<ItemData> {
    // 定义并初始化第二个网格的数据项数组
    let secondGridData: ItemData[] = [
    // "置顶"项
      new ItemData($r('app.string.mainPage_top'), $r('app.media.top'), 'top', $r('app.string.mainPage_text_top')),
      // "最新"项
      new ItemData($r('app.string.mainPage_new'), $r('app.media.new'), 'new', $r('app.string.mainPage_text_new')),
      // "品牌"项
      new ItemData($r('app.string.mainPage_brand'), $r('app.media.brand'), 'brand',
        $r('app.string.mainPage_text_brand')),
      // "发现"项
      new ItemData($r('app.string.mainPage_found'), $r('app.media.found'), 'found',
        $r('app.string.mainPage_text_found'))
    ];
    // 返回第二个网格的数据项数组
    return secondGridData;
  }

  getSettingListData(): Array<ItemData> {
    // 定义并初始化设置列表的数据项数组
    let settingListData: ItemData[] = [
      new ItemData($r('app.string.setting_list_news'), $r('app.media.news'), 'news', $r('app.media.ic_public_switch_camera')),
      new ItemData($r('app.string.setting_list_data'), $r('app.media.data'), 'data'),
      new ItemData($r('app.string.setting_list_menu'), $r('app.media.menu'), 'menu'),
      new ItemData($r('app.string.setting_list_about'), $r('app.media.about'), 'about'),
      new ItemData($r('app.string.setting_list_storage'), $r('app.media.storage'), 'storage'),
      new ItemData($r('app.string.setting_list_privacy'), $r('app.media.privacy'), 'privacy')
    ];
    // 返回设置列表的数据项数组
    return settingListData;
  }

}
export default new HomeViewVO();

