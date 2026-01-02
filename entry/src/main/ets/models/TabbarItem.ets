export class TabbarItem {
  index: number = 0
  title: string = ''
  //选中的图片
  icon_selected: Resource = $r('app.media.startIcon')
  //默认图片
  icon_normal: Resource = $r('app.media.foreground')
}

export const tabbarItemList: TabbarItem[] = [
  {
    index:0,
    title:'首页',
    icon_selected: $r('app.media.HomepageOn'),
    icon_normal: $r("app.media.HomePageOff")
  },
  {
    index:1,
    title:'分类',
    icon_selected: $r('app.media.ClassificationOn'),
    icon_normal: $r('app.media.ClassificationOff')
  },
  {
    index:2,
    title:'发布',
    icon_selected: $r('app.media.addOn'),
    icon_normal: $r('app.media.addoff')
  },
  {
    index:3,
    title:'贴吧',
    icon_selected: $r('app.media.CommentOn'),
    icon_normal: $r('app.media.CommentOff')
  },
  {
    index:4,
    title:'我的',
    icon_selected: $r('app.media.MineOn'),
    icon_normal: $r('app.media.MineOff')
  }
]