import CommonConstants from '../common/constants/CommonConstants';

import {Calculator} from '../view/Calculator';
import mainViewModel from '../models/HomeViewVO';
import {PracticlePage} from '../pages/PracticlePage';
import ItemData from '../models/ItemDataVO';

@Component
export default struct Home{
  private swiperController: SwiperController = new SwiperController();

  @Provide('NavPathStack') NavPathStack: NavPathStack = new NavPathStack();

  @Builder PagesMap(name: string) {
    if (name === 'Calculator') {
      Calculator();
    }else if (name === 'PracticlePage'){
     PracticlePage();
    }
    else {
      Text('Page not found:' + name)
        .fontSize(20)
        .fontColor(Color.Red)
    }
  }

  build() {
    Navigation(this.NavPathStack) {
      Scroll() { // 创建可滚动容器
        Column({ space: CommonConstants.COMMON_SPACE }) { // 使用列布局
          // 标题部分
          Column() {
            Text("华立校园")// 显示标题文本
              .fontWeight(FontWeight.Medium)
              .fontSize($r('app.float.page_title_text_size'))
              .margin({ top: $r('app.float.mainPage_tabTitles_margin') })
              .padding({ left: $r('app.float.mainPage_tabTitles_padding') })
          }
          .width(CommonConstants.FULL_PARENT)
          .alignItems(HorizontalAlign.Start)

          // 轮播图部分
          Swiper(this.swiperController) {
            ForEach(mainViewModel.getSwiperImages(), (img: Resource) => {
              Image(img)
                .borderRadius($r('app.float.home_swiper_borderRadius'))
            }, (img: Resource) => JSON.stringify(img.id))
          }
          .margin({ top: $r('app.float.home_swiper_margin') })
          .autoPlay(true)

          // 第一个网格：功能或分类展示
          Grid() {
            ForEach(mainViewModel.getFirstGridData(), (item: ItemData) => {
              GridItem() {
                Column() {
                  Image(item.img)
                    .width($r('app.float.home_homeCell_size'))
                    .height($r('app.float.home_homeCell_size'))
                  Text(item.title)
                    .fontSize($r('app.float.little_text_size'))
                    .margin({ top: $r('app.float.home_homeCell_margin') })
                }.onClick(() => {
                  if (item.key === 'calculator') {
                    this.NavPathStack.pushPath({ name: 'Calculator' });
                  }else if (item.key === 'practicle'){
                    this.NavPathStack.pushPath({ name: 'PracticlePage' });
                  }
                })
              }
            }, (item: ItemData) => JSON.stringify(item))
          }
          .columnsTemplate('1fr 1fr 1fr 1fr')
          .rowsTemplate('1fr 1fr')
          .columnsGap($r('app.float.home_grid_columnsGap'))
          .rowsGap($r('app.float.home_grid_rowGap'))
          .padding({ top: $r('app.float.home_grid_padding'), bottom: $r('app.float.home_grid_padding') })
          .height($r('app.float.home_grid_height'))
          .backgroundColor(Color.White)
          .borderRadius($r('app.float.home_grid_borderRadius'))


          Text($r('app.string.home_list'))
            .fontSize($r('app.float.normal_text_size'))
            .fontWeight(FontWeight.Medium)
            .width(CommonConstants.FULL_PARENT)
            .margin({ top: $r('app.float.home_text_margin') })

          // 第二个网格：列表或推荐内容展示
          Grid() {
            ForEach(mainViewModel.getSecondGridData(), (secondItem: ItemData) => {
              GridItem() {
                Column() {
                  Text(secondItem.title)
                    .fontSize($r('app.float.normal_text_size'))
                    .fontWeight(FontWeight.Medium)
                  Text(secondItem.others)
                    .margin({ top: $r('app.float.home_list_margin') })
                    .fontSize($r('app.float.little_text_size'))
                    .fontColor($r('app.color.home_grid_fontColor'))
                }
                .alignItems(HorizontalAlign.Start)
              }
              .padding({ top: $r('app.float.home_list_padding'), left: $r('app.float.home_list_padding') })
              .align(Alignment.TopStart)
              .backgroundImage(secondItem.img)
              .backgroundImageSize(ImageSize.Cover)
              .width(CommonConstants.FULL_PARENT)
              .height(CommonConstants.FULL_PARENT)
            }, (secondItem: ItemData) => JSON.stringify(secondItem))
          }
          .width(CommonConstants.FULL_PARENT)
          .height($r('app.float.home_secondGrid_height'))
          .columnsTemplate('1fr 1fr')
          .rowsTemplate('1fr 1fr')
          .columnsGap($r('app.float.home_grid_columnsGap'))
          .rowsGap($r('app.float.home_grid_rowGap'))
          .margin({ bottom: $r('app.float.setting_button_bottom') })
        }
      }
          .scrollBar(BarState.Off)
          .height(CommonConstants.FULL_PARENT)
        }
          .navDestination(this.PagesMap)
          .mode(NavigationMode.Stack)
          .hideToolBar(true)
          .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
        }
      }