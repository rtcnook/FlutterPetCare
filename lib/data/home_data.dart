class ServiceItem {
  final String title;
  final String desc;
  final String price;

  ServiceItem(this.title, this.desc, this.price);
}

class SpaceItem {
  final String src;
  final String title;

  SpaceItem(this.src, this.title);
}

class PackageItem {
  final String name;
  final String price;
  final List<String> items;

  PackageItem(this.name, this.price, this.items);
}

const String storePhone = "13800000000";

const Map<String, String> homeImages = {
  "hero": "assets/images/ai-hero-main.png",
  "story": "assets/images/ai-store-story.png",
};

final List<ServiceItem> services = [
  ServiceItem("基础洗护", "温和清洁、吹干梳理、耳部清洁和指甲修剪。", "¥88 起"),
  ServiceItem("精致美容", "根据体型和毛量做修剪造型，保留可爱轮廓。", "¥168 起"),
  ServiceItem("皮毛护理", "针对干燥、打结和换毛期做深层护理。", "¥128 起"),
];

final List<SpaceItem> spaces = [
  SpaceItem("assets/images/ai-store-space-1.png", "独立洗护区"),
  SpaceItem("assets/images/ai-store-space-2.png", "低噪烘干整理区"),
  SpaceItem("assets/images/ai-store-space-3.png", "接待等待区"),
  SpaceItem("assets/images/ai-store-space-4.png", "精细护理区"),
];

final List<PackageItem> packages = [
  PackageItem("轻柔净洗", "¥88", ["基础清洁", "吹干梳理", "耳爪护理"]),
  PackageItem("蓬松护理", "¥168", ["精洗护理", "护毛修复", "局部修剪"]),
  PackageItem("造型套餐", "¥268", ["全身修剪", "造型设计", "护理复查"]),
];
