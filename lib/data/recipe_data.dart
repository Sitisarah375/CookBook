import '../models/recipe.dart';

final List<Recipe> recipes = [
  // 1. VANILLA CAKE
  Recipe(
    id: 1,
    name: 'Vanilla Cake',
    category: 'Dessert',
    image: 'assets/images/cake.jpg',
    description:
        'Cake vanilla dengan tekstur lembut dan aroma vanila yang harum. Cocok disajikan sebagai camilan atau hidangan penutup.',
    duration: '45 menit',
    difficulty: 'Sedang',
    ingredients: [
      '200 gram tepung terigu',
      '150 gram gula pasir',
      '3 butir telur',
      '100 gram margarin cair',
      '100 ml susu cair',
      '1 sendok teh baking powder',
      '1 sendok teh ekstrak vanila',
    ],
    steps: [
      'Panaskan oven pada suhu 180 derajat Celsius.',
      'Kocok telur dan gula hingga mengembang.',
      'Masukkan tepung terigu dan baking powder.',
      'Tambahkan susu, margarin cair, dan vanila.',
      'Aduk semua bahan hingga tercampur rata.',
      'Tuangkan adonan ke dalam loyang.',
      'Panggang selama 30-35 menit hingga matang.',
      'Dinginkan cake sebelum disajikan.',
    ],
  ),

  // 2. NASI GORENG TELUR EMAS PHOENIX
  Recipe(
    id: 2,
    name: 'Nasi Goreng Telur Emas Phoenix',
    category: 'Chinese Food',
    image: 'assets/images/nasigoreng.jpg',
    description:
        'Nasi goreng telur emas khas China. Kuning telur melapisi setiap butir nasi sehingga menghasilkan warna keemasan dan rasa gurih.',
    duration: '15 menit',
    difficulty: 'Mudah',
    ingredients: [
      '2 piring nasi putih dingin',
      '3 butir telur',
      '2 siung bawang putih',
      '2 batang daun bawang',
      '1/2 sendok teh garam',
      '1/4 sendok teh lada putih',
      '1 sendok makan minyak goreng',
    ],
    steps: [
      'Pisahkan kuning telur dari putih telur.',
      'Campurkan kuning telur dengan nasi hingga setiap butir terlapisi.',
      'Panaskan minyak dalam wajan.',
      'Tumis bawang putih hingga harum.',
      'Masukkan putih telur dan orak-arik hingga matang.',
      'Masukkan nasi yang sudah dicampur kuning telur.',
      'Aduk dan goreng hingga nasi berwarna kuning keemasan.',
      'Tambahkan garam dan lada putih.',
      'Masukkan daun bawang, aduk rata, lalu sajikan.',
    ],
  ),

  // 3. UDANG ASAM MANIS
  Recipe(
    id: 3,
    name: 'Udang Asam Manis',
    category: 'Seafood',
    image: 'assets/images/udang.jpg',
    description:
        'Hidangan udang dengan saus asam manis yang segar dan gurih. Cocok disajikan bersama nasi putih hangat.',
    duration: '25 menit',
    difficulty: 'Sedang',
    ingredients: [
      '250 gram udang segar',
      '3 siung bawang putih',
      '1/2 buah bawang bombai',
      '3 sendok makan saus tomat',
      '1 sendok makan saus sambal',
      '1 sendok makan saus tiram',
      '1 sendok makan air jeruk nipis',
      '1 sendok teh gula',
      'Garam secukupnya',
      'Minyak goreng secukupnya',
    ],
    steps: [
      'Bersihkan udang dan buang bagian yang tidak diperlukan.',
      'Lumuri udang dengan sedikit garam dan jeruk nipis.',
      'Panaskan minyak lalu tumis bawang putih dan bawang bombai.',
      'Masukkan udang dan masak hingga berubah warna.',
      'Tambahkan saus tomat, saus sambal, dan saus tiram.',
      'Masukkan gula dan sedikit air.',
      'Aduk hingga saus mengental dan meresap.',
      'Koreksi rasa lalu sajikan selagi hangat.',
    ],
  ),

  // 4. SAMBAL MATAH
  Recipe(
    id: 4,
    name: 'Sambal Matah',
    category: 'Indonesian Sambal',
    image: 'assets/images/sambal.jpg',
    description:
        'Sambal khas Bali yang dibuat dari irisan bawang merah, cabai, serai, dan jeruk limau. Memiliki rasa pedas, segar, dan aroma yang khas.',
    duration: '10 menit',
    difficulty: 'Mudah',
    ingredients: [
      '10 siung bawang merah',
      '8 buah cabai rawit merah',
      '2 batang serai',
      '3 lembar daun jeruk',
      '1 buah jeruk limau',
      '1/2 sendok teh garam',
      '1/2 sendok teh gula',
      '3 sendok makan minyak kelapa panas',
    ],
    steps: [
      'Iris tipis bawang merah dan cabai rawit.',
      'Iris bagian putih serai hingga tipis.',
      'Buang tulang daun jeruk lalu iris halus.',
      'Campurkan semua bahan dalam mangkuk.',
      'Tambahkan garam dan gula.',
      'Panaskan minyak kelapa hingga cukup panas.',
      'Tuangkan minyak ke dalam campuran sambal.',
      'Tambahkan perasan jeruk limau.',
      'Aduk rata dan sambal matah siap disajikan.',
    ],
  ),
];
