class SellerProduct {
  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;
  int stock;
  final String imageUrl;
  final String tag;
  final double rating;
  final int totalSold;
  final double revenue;
  final String description;
  final String harvestDate;
  final List<String> tags;

  SellerProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.stock,
    required this.imageUrl,
    required this.tag,
    required this.rating,
    required this.totalSold,
    required this.revenue,
    required this.description,
    required this.harvestDate,
    required this.tags,
  });
}

class SellerOrder {
  final String id;
  final String buyerName;
  final String buyerPhone;
  final List<String> items;
  final double total;
  final String date;
  String status;
  final String address;

  SellerOrder({
    required this.id,
    required this.buyerName,
    required this.buyerPhone,
    required this.items,
    required this.total,
    required this.date,
    required this.status,
    required this.address,
  });
}

class ProductReview {
  final String reviewerName;
  final String initial;
  final String productName;
  final double rating;
  final String date;
  final String comment;

  ProductReview({
    required this.reviewerName,
    required this.initial,
    required this.productName,
    required this.rating,
    required this.date,
    required this.comment,
  });
}

// ─── Mock Data ────────────────────────────────────────────────────────────────

class MockData {
  static List<SellerProduct> products = [
    SellerProduct(
      id: 'P001',
      name: 'Tomatoes',
      category: 'Vegetables',
      price: 45,
      unit: 'kg',
      stock: 120,
      imageUrl: 'https://images.unsplash.com/photo-1546094096-0df4bcabd337?w=300&q=80',
      tag: 'Organic',
      rating: 4.8,
      totalSold: 340,
      revenue: 15300,
      description: 'Juicy vine-ripened tomatoes grown without pesticides.',
      harvestDate: '01 Apr 2026',
      tags: ['organic', 'fresh'],
    ),
    SellerProduct(
      id: 'P002',
      name: 'Alphonso Mangoes',
      category: 'Fruits',
      price: 320,
      unit: 'dozen',
      stock: 40,
      imageUrl: 'https://images.unsplash.com/photo-1553279768-865429fa0078?w=300&q=80',
      tag: 'Premium',
      rating: 4.9,
      totalSold: 95,
      revenue: 30400,
      description: 'Premium Alphonso mangoes, sweet and aromatic.',
      harvestDate: '28 Mar 2026',
      tags: ['premium', 'seasonal'],
    ),
    SellerProduct(
      id: 'P003',
      name: 'Basmati Rice',
      category: 'Grains',
      price: 85,
      unit: 'kg',
      stock: 8,
      imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=300&q=80',
      tag: 'Farm Direct',
      rating: 4.6,
      totalSold: 210,
      revenue: 17850,
      description: 'Long grain aromatic basmati rice, pesticide-free.',
      harvestDate: '15 Feb 2026',
      tags: ['pesticide-free'],
    ),
    SellerProduct(
      id: 'P004',
      name: 'Fresh Coriander',
      category: 'Herbs',
      price: 15,
      unit: 'bundle',
      stock: 200,
      imageUrl: 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&q=80',
      tag: 'Organic',
      rating: 4.5,
      totalSold: 520,
      revenue: 7800,
      description: 'Freshly cut green coriander bundles, daily fresh.',
      harvestDate: '04 Apr 2026',
      tags: ['organic', 'daily-fresh'],
    ),
    SellerProduct(
      id: 'P005',
      name: 'A2 Cow Milk',
      category: 'Dairy',
      price: 55,
      unit: 'litre',
      stock: 60,
      imageUrl: 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=300&q=80',
      tag: 'Fresh',
      rating: 4.7,
      totalSold: 890,
      revenue: 48950,
      description: 'Pure A2 cow milk, fresh every morning.',
      harvestDate: '06 Apr 2026',
      tags: ['A2', 'daily-fresh'],
    ),
    SellerProduct(
      id: 'P006',
      name: 'Green Chillies',
      category: 'Vegetables',
      price: 40,
      unit: 'kg',
      stock: 75,
      imageUrl: 'https://images.unsplash.com/photo-1588252958491-6a97c17b4222?w=300&q=80',
      tag: 'Spicy',
      rating: 4.4,
      totalSold: 180,
      revenue: 7200,
      description: 'Hot green chillies straight from the farm.',
      harvestDate: '03 Apr 2026',
      tags: ['spicy', 'fresh'],
    ),
  ];

  static List<SellerOrder> orders = [
    SellerOrder(
      id: '#ORD-1021',
      buyerName: 'Priya Sharma',
      buyerPhone: '+91 98765 43210',
      items: ['A2 Cow Milk × 5 litres'],
      total: 275,
      date: '06 Apr 2026',
      status: 'Pending',
      address: '12, MG Road, Bengaluru',
    ),
    SellerOrder(
      id: '#ORD-1020',
      buyerName: 'Ramesh Kumar',
      buyerPhone: '+91 87654 32109',
      items: ['Alphonso Mangoes × 2 dozen'],
      total: 640,
      date: '06 Apr 2026',
      status: 'Processing',
      address: '45, Anna Nagar, Chennai',
    ),
    SellerOrder(
      id: '#ORD-1019',
      buyerName: 'Anita Mehta',
      buyerPhone: '+91 76543 21098',
      items: ['Tomatoes × 3 kg', 'Green Chillies × 0.5 kg'],
      total: 155,
      date: '05 Apr 2026',
      status: 'Delivered',
      address: '8, Baner Road, Pune',
    ),
    SellerOrder(
      id: '#ORD-1018',
      buyerName: 'Sanjay Tiwari',
      buyerPhone: '+91 65432 10987',
      items: ['Basmati Rice × 5 kg'],
      total: 425,
      date: '05 Apr 2026',
      status: 'Delivered',
      address: '22, Connaught Place, Delhi',
    ),
    SellerOrder(
      id: '#ORD-1017',
      buyerName: 'Lakshmi Rao',
      buyerPhone: '+91 54321 09876',
      items: ['Fresh Coriander × 10 bundles', 'Tomatoes × 2 kg'],
      total: 240,
      date: '04 Apr 2026',
      status: 'Delivered',
      address: '5, Jubilee Hills, Hyderabad',
    ),
  ];

  static List<ProductReview> reviews = [
    ProductReview(
      reviewerName: 'Priya Sharma',
      initial: 'PS',
      productName: 'Alphonso Mangoes',
      rating: 5,
      date: '05 Apr 2026',
      comment: 'Absolutely the best mangoes this season! Sweet, juicy and delivered fresh. Will order again.',
    ),
    ProductReview(
      reviewerName: 'Ramesh Kumar',
      initial: 'RK',
      productName: 'A2 Cow Milk',
      rating: 5,
      date: '04 Apr 2026',
      comment: 'The milk is so creamy and fresh. My kids love it. Consistent quality every day. Highly recommended!',
    ),
    ProductReview(
      reviewerName: 'Anita Mehta',
      initial: 'AM',
      productName: 'Tomatoes',
      rating: 4,
      date: '03 Apr 2026',
      comment: 'Very fresh and good quality tomatoes. A couple were slightly soft but mostly excellent.',
    ),
    ProductReview(
      reviewerName: 'Sanjay Tiwari',
      initial: 'ST',
      productName: 'Basmati Rice',
      rating: 5,
      date: '02 Apr 2026',
      comment: 'Amazing fragrance and taste. Long grain and cooked perfectly. Best basmati at this price.',
    ),
    ProductReview(
      reviewerName: 'Kavita Nair',
      initial: 'KN',
      productName: 'Fresh Coriander',
      rating: 4,
      date: '01 Apr 2026',
      comment: 'Very fresh coriander, stays good for 4-5 days in the fridge. Generously packed.',
    ),
  ];
}
