import { test } from '../api/api';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {

      Button()
        .onClick(()=>{
          test()
            .then((res)=>{
              console.log("zzh test api: " + JSON.stringify(res))
            })

        })
    }
    .height('100%')
    .width('100%')
  }
}