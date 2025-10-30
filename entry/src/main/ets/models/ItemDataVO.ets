
export default class ItemDataVO {
  title: Resource;
  img: Resource;
  key: string;
  others?: Resource;

  constructor(title: Resource, img: Resource, key: string, others?: Resource) {
    this.title = title;
    this.img = img;
    this.key = key;
    this.others = others;
  }
}

