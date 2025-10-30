import { it } from '@ohos/hypium'
import Discoveryge from './Discoveryge'
import Mymine from './Mymine'
import {TabBarClass}from '../models/tab'
import Connect from './Connect'
import Home from './Home'

@Entry
@Component
struct Index {
  @State tabList:TabBarClass[]=[{
    title:'首页',
    name:'home',
    icon:$r('app.media.ic_home'),
    selectIcon:$r('app.media.ic_home_filled')
  },{
    title:'微信',
    name:'connect',
    icon:$r('app.media.ic_public_message'),
    selectIcon:$r('app.media.ic_public_message_filled')
  },{
    title:'发现',
    name:'discovery',
    icon:$r('app.media.a'),
    selectIcon:$r('app.media.b')
  },{
    title:'我',
    name:'mymine',
    icon:$r('app.media.ic_public_contacts_group'),
    selectIcon:$r('app.media.ic_public_contacts_group_filled')
  }]
  @State currentIndex:number = 0

  @Builder commonTabBar(item:TabBarClass){
    Row(){
      Column(){
        Image(this.tabList[this.currentIndex].name === item.name ? item.selectIcon : item.icon)
          .width(20)
          .height(20)

        Text(item.title)
          .fontSize(12)
          .fontColor(this.tabList[this.currentIndex].name === item.name
            ?$r('app.color.primary')
            :$r('app.color.text_primary'))
          .margin({top:5})
      }
    }
  }
  build() {
    Column(){
      Tabs({index:$$this.currentIndex}){
        ForEach(this.tabList,(item:TabBarClass)=>{
          TabContent(){
            if (item.name === 'home') {
              Home()
            }else  if (item.name === 'connect'){
              Connect()
            }else  if (item.name === 'discovery') {
              Discoveryge()
            }else  if (item.name === 'mymine') {
             Mymine()
            }else{
            }
          }
          .tabBar(this.commonTabBar(item))
        },(item:TabBarClass)=>item.name)
      }
      .barPosition(BarPosition.End)
    }.width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}