import {DefaultUserList,UserInfo} from  '../models/user'
import {router} from '@kit.ArkUI'

@Preview
@Component
struct Connect {
  @State
  @Watch('filterName')
  searchName: string = ""
  @State
  filterList: UserInfo[] = []

  filterName() {
    this.filterList = DefaultUserList.filter((userInfo:UserInfo)=>{
      return userInfo.username.includes(this.searchName)
    })
  }

  aboutToAppear(): void {
    this.filterList = DefaultUserList
  }

  build() {
    Column() {
      Search({ placeholder: "搜索", value: $$this.searchName })
        .height(30)
        .backgroundColor($r('app.color.white'))
        .borderRadius(4)
        .margin(20)

      List() {
        ForEach(this.filterList, (item: UserInfo) => {
          ListItem() {
            Row({ space: 10 }) {
              Image(item.avatar)
                .width(30)
                .height(30)
                .borderRadius(4)

              Column() {
                Text(item.username)
                  .fontColor($r('app.color.text_primary'))
                  .fontSize(14)
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)
              .justifyContent(FlexAlign.Start)
            }
            .width('100%')
            .height(60)
            .padding({
              left: 10,
              right: 10
            })
            .stateStyles({
              pressed: {
                .backgroundColor($r('app.color.back_color'))
              },
              normal: {
                .backgroundColor($r('app.color.white'))
              }
            })
          }
          .onClick(() => {
            router.pushUrl({
              url: 'pages/chatdetail/ChatDetail',
              params: item
            })
          })
        }, (item: UserInfo) => item.user_id)
      }
      .backgroundColor($r('app.color.white'))
      .divider({
        strokeWidth: 1,
        color: $r('app.color.border_color')
      })
    }
    .backgroundColor($r('app.color.back_color'))
    .height('100%')
  }
}
export default Connect

