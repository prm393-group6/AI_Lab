class Phone {
  final String id;
  final String name;
  final String brand;
  final String price;
  final String chip;
  final String ramRom;

  Phone({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.chip,
    required this.ramRom,
  });
}

final List<Phone> phoneDatabase = [
  Phone(
    id: 'P01',
    name: 'iPhone 15 Pro Max',
    brand: 'Apple',
    price: '29,990,000 VNĐ',
    chip: 'A17 Pro',
    ramRom: '8GB/256GB',
  ),
  Phone(
    id: 'P02',
    name: 'Samsung Galaxy S24 Ultra',
    brand: 'Samsung',
    price: '31,490,000 VNĐ',
    chip: 'Snapdragon 8 Gen 3',
    ramRom: '12GB/512GB',
  ),
  Phone(
    id: 'P03',
    name: 'Xiaomi 14',
    brand: 'Xiaomi',
    price: '19,990,000 VNĐ',
    chip: 'Snapdragon 8 Gen 3',
    ramRom: '12GB/256GB',
  ),
  Phone(
    id: 'P04',
    name: 'OPPO Find N3 Flip',
    brand: 'OPPO',
    price: '22,990,000 VNĐ',
    chip: 'Dimensity 9200+',
    ramRom: '12GB/256GB',
  ),
];
