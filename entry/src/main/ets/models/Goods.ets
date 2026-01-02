export class Goods{
  id?: number
  name: string = ''
  image: ResourceStr = ''
  price?: number
  //数量
  count : string = ''
  //卖家
  owner?: string
  //跳转
  url?: string
  //用户头像
  avatar?:ResourceStr = ''
  //重量
  weight : string = ''
  //浏览量
  views? : number
}

export const commodity: Goods[] = [
  {
    name: '黑山羊',
    price: 18,
    image: $r('app.media.shanyang'),
    avatar:$r('app.media.avatar'),
    count: '50',
    weight:'90',
    owner:'用户0017',
  },
  {
    name: '白山羊',
    price: 20,
    image: $r('app.media.shanyang2'),
    avatar:$r('app.media.avatar'),
    count: '300',
    weight:'100',
    owner:'用户0015',
  },
  {
    name: '公牛',
    price: 19,
    image: $r('app.media.niu1'),
    avatar:$r('app.media.avatar'),
    count: '700',
    weight:'500',
    owner:'用户0014'
  },
  {
    name: '母牛',
    price: 21,
    image: $r('app.media.niu2'),
    avatar:$r('app.media.avatar'),
    count: '300',
    weight:'400',
    owner:'用户0014'
  },
  {
    name: '白山羊',
    price: 14,
    image: $r('app.media.shanyang2'),
    avatar:$r('app.media.avatar'),
    count: '800',
    weight:'80',
    owner:'用户0013'
  },
  {
    name: '公牛',
    price: 18,
    image: $r('app.media.niu1'),
    avatar:$r('app.media.avatar'),
    count: '100',
    weight:'600',
    owner:'用户0012'
  },
  {
    name: '母牛',
    price: 25,
    image: $r('app.media.niu2'),
    avatar:$r('app.media.avatar'),
    count: '600',
    weight:'400',
    owner:'用户0011'
  },
  {
    name: '黑山羊',
    price: 17,
    image: $r('app.media.shanyang'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0010'
  }
]

export const commodity2: Goods[] = [
  {
    name: '母牛',
    price: 18,
    image: $r('app.media.niu2'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0009'
  },
  {
    name: '白山羊',
    price: 18,
    image: $r('app.media.shanyang2'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0008'
  },
  {
    name: '公牛',
    price: 18,
    image: $r('app.media.niu1'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0007'
  },
  {
    name: '黑山羊',
    price: 18,
    image: $r('app.media.shanyang'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0006'
  },
  {
    name: '母牛',
    price: 18,
    image: $r('app.media.niu2'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0005'
  },

  {
    name: '公牛',
    price: 18,
    image: $r('app.media.niu1'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0004'
  },

  {
    name: '白山羊',
    price: 18,
    image: $r('app.media.shanyang2'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0003'
  },
  {
    name: '黑山羊',
    price: 18,
    image: $r('app.media.shanyang'),
    avatar:$r('app.media.avatar'),
    count: '200',
    weight:'100',
    owner:'用户0002'
  }
]