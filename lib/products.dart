class Product {
  final String name;
  final List<String> tags;
  final bool alwaysCanadian;
  final String? originNote;

  Product({
    required this.name,
    required this.tags,
    this.alwaysCanadian = true,
    this.originNote,
  });
}

final Map<String, List<Product>> productCategories = {
  'A': [
    Product(
      name: 'Armstrong Cheese',
      tags: ['dairy', 'cheese', 'dairy products', 'snacks', 'cooking'],
    ),
    Product(
      name: 'Aero Chocolate Bar',
      tags: ['chocolate', 'candy', 'snacks', 'confectionery', 'nestle'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Arctic Gardens Vegetables',
      tags: ['frozen', 'vegetables', 'produce', 'side dish', 'healthy'],
    ),
    Product(
      name: 'Astro Original Yogurt',
      tags: ['dairy', 'yogurt', 'breakfast', 'snacks', 'protein'],
    ),
    Product(
      name: 'Allen\'s Apple Juice',
      tags: ['juice', 'beverages', 'apple', 'drinks', 'breakfast'],
    ),
    Product(
      name: 'Aylmer Tomatoes',
      tags: ['canned', 'tomatoes', 'vegetables', 'sauce', 'cooking'],
    ),
    Product(
      name: 'ACE Bakery Baguette',
      tags: ['bread', 'bakery', 'baguette', 'fresh', 'artisan'],
    ),
    Product(
      name: 'Armstrong Mild Cheddar',
      tags: ['cheese', 'cheddar', 'dairy', 'sandwich', 'snacks'],
    ),
  ],
  'B': [
    Product(
      name: 'Bee Maid Honey',
      tags: ['honey', 'sweetener', 'natural', 'breakfast', 'baking'],
    ),
    Product(
      name: 'Balderson Cheese',
      tags: ['dairy', 'cheese', 'premium', 'aged', 'cheddar'],
    ),
    Product(
      name: 'Beatrice 2% Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Bick\'s Dill Pickles',
      tags: ['pickles', 'condiments', 'vegetables', 'snacks', 'sandwich'],
    ),
    Product(
      name: 'Black Diamond Cheese Slices',
      tags: ['dairy', 'cheese', 'sandwich', 'lunch', 'sliced'],
    ),
    Product(
      name: 'Breton Original Crackers',
      tags: [
        'crackers',
        'snacks',
        'appetizers',
        'cheese companion',
        'biscuits'
      ],
    ),
    Product(
      name: 'Bob\'s Red Mill Oats',
      tags: ['oats', 'breakfast', 'cereal', 'healthy', 'organic'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Betty Crocker Cake Mix',
      tags: ['baking', 'cake', 'dessert', 'mix', 'sweet'],
      alwaysCanadian: false,
    ),
  ],
  'C': [
    Product(
      name: 'Catelli Pasta',
      tags: ['pasta', 'dinner', 'spaghetti', 'italian', 'pantry staple'],
    ),
    Product(
      name: 'Chapman\'s Vanilla Ice Cream',
      tags: ['frozen', 'dessert', 'ice cream', 'vanilla', 'treats'],
    ),
    Product(
      name: 'Christie Oreo Cookies',
      tags: ['snacks', 'cookies', 'baked goods', 'dessert', 'treats'],
    ),
    Product(
      name: 'Coffee Crisp Chocolate Bar',
      tags: ['chocolate', 'candy', 'snacks', 'confectionery', 'nestle'],
    ),
    Product(
      name: 'Clover Leaf Tuna',
      tags: ['canned', 'tuna', 'fish', 'protein', 'sandwich'],
    ),
    Product(
      name: 'Compliments Butter',
      tags: ['dairy', 'butter', 'baking', 'cooking', 'spread'],
    ),
    Product(
      name: 'Campbell\'s Soup',
      tags: ['soup', 'canned', 'lunch', 'quick meal', 'tomato'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Carnation Evaporated Milk',
      tags: ['canned milk', 'baking', 'cooking', 'dairy', 'dessert'],
      alwaysCanadian: false,
    ),
  ],
  'D': [
    Product(
      name: 'Dare Maple Leaf Cookies',
      tags: ['snacks', 'cookies', 'baked goods', 'dessert', 'canadian'],
    ),
    Product(
      name: 'Dairyland Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Dempster\'s Whole Grain Bread',
      tags: ['bread', 'baked goods', 'bakery', 'sandwich', 'breakfast'],
    ),
    Product(
      name: 'Delissio Rising Crust Pizza',
      tags: ['frozen', 'pizza', 'dinner', 'quick meals', 'nestle'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Dr. Oetker Pizza',
      tags: ['frozen', 'pizza', 'dinner', 'quick meal', 'italian'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Duncan Hines Cake Mix',
      tags: ['baking', 'cake', 'dessert', 'mix', 'sweet'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Dare Bear Paws Cookies',
      tags: ['cookies', 'kids', 'lunch', 'snacks', 'treats'],
    ),
    Product(
      name: 'Double Rainbow Eggs',
      tags: ['eggs', 'dairy', 'breakfast', 'baking', 'protein'],
    ),
  ],
  'E': [
    Product(
      name: 'E.D. Smith Triple Fruits Spread',
      tags: ['jam', 'preserves', 'spreads', 'breakfast', 'fruit'],
    ),
    Product(
      name: 'E.D. Smith Pie Filling',
      tags: ['pie filling', 'baking', 'dessert', 'fruit', 'sweet'],
    ),
    Product(
      name: 'Egg Farmers of Canada Eggs',
      tags: ['eggs', 'breakfast', 'baking', 'protein', 'fresh'],
    ),
    Product(
      name: 'Excel Gum',
      tags: ['gum', 'candy', 'breath mint', 'dental', 'wrigley'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Emerald Grasslands Butter',
      tags: ['butter', 'dairy', 'grass-fed', 'cooking', 'baking'],
    ),
    Product(
      name: 'Ethical Bean Coffee',
      tags: ['coffee', 'beverages', 'fair trade', 'organic', 'drinks'],
    ),
    Product(
      name: 'English Bay Cookies',
      tags: ['cookies', 'baked goods', 'dessert', 'snacks', 'sweet'],
    ),
    Product(
      name: 'Evian Water',
      tags: ['water', 'beverages', 'bottled water', 'drinks', 'mineral'],
      alwaysCanadian: false,
    ),
  ],
  'F': [
    Product(
      name: 'Fontaine Santé Hummus',
      tags: ['dips', 'spreads', 'hummus', 'healthy', 'snacks'],
    ),
    Product(
      name: 'French\'s Ketchup',
      tags: ['condiments', 'ketchup', 'sauce', 'tomato', 'sandwich'],
    ),
    Product(
      name: 'Five Roses Flour',
      tags: ['flour', 'baking', 'pantry staple', 'bread', 'cooking'],
    ),
    Product(
      name: 'Flamingo Frozen Chicken',
      tags: ['chicken', 'frozen', 'meat', 'protein', 'dinner'],
    ),
    Product(
      name: 'Fraser Valley Milk',
      tags: ['milk', 'dairy', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Freybe Sausage',
      tags: ['meat', 'sausage', 'deli', 'protein', 'european'],
    ),
    Product(
      name: 'Fressy Bessie Ice Pops',
      tags: ['frozen', 'dessert', 'popsicle', 'fruit', 'kids'],
    ),
    Product(
      name: 'Farmers Market Soup',
      tags: ['soup', 'organic', 'healthy', 'quick meal', 'vegetables'],
    ),
  ],
  'G': [
    Product(
      name: 'Gay Lea Butter',
      tags: ['dairy', 'butter', 'baking', 'cooking', 'spreads'],
    ),
    Product(
      name: 'Grimm\'s Fine Foods Sausages',
      tags: ['meat', 'sausages', 'deli', 'protein', 'dinner'],
    ),
    Product(
      name: 'Great Value Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Green Giant Vegetables',
      tags: ['vegetables', 'frozen', 'canned', 'side dish', 'healthy'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Grandma Martin\'s Muffins',
      tags: ['bakery', 'muffins', 'breakfast', 'snacks', 'baked goods'],
    ),
    Product(
      name: 'Grissol Melba Toast',
      tags: ['crackers', 'toast', 'snacks', 'appetizers', 'crisp'],
    ),
    Product(
      name: 'Guru Energy Drink',
      tags: ['energy drink', 'beverages', 'caffeine', 'organic', 'natural'],
    ),
    Product(
      name: 'Gosling\'s Ginger Beer',
      tags: ['beverages', 'ginger beer', 'soda', 'mixer', 'drinks'],
      alwaysCanadian: false,
    ),
  ],
  'H': [
    Product(
      name: 'Habitant Pea Soup',
      tags: ['soup', 'canned goods', 'pea soup', 'meals', 'french canadian'],
    ),
    Product(
      name: 'Highliner Fish Sticks',
      tags: ['seafood', 'fish', 'frozen', 'dinner', 'protein'],
    ),
    Product(
      name: 'Hawkins Cheezies',
      tags: ['snacks', 'cheese puffs', 'chips', 'crunchy', 'salty'],
    ),
    Product(
      name: 'Heinz Ketchup',
      tags: ['condiments', 'ketchup', 'sauce', 'tomato', 'bbq'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Harmony Organic Milk',
      tags: ['dairy', 'organic', 'milk', 'beverages', 'breakfast'],
    ),
    Product(
      name: 'Hershey\'s Chocolate',
      tags: ['chocolate', 'candy', 'snacks', 'treats', 'confectionery'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Holy Crap Cereal',
      tags: ['cereal', 'breakfast', 'organic', 'health food', 'fiber'],
    ),
    Product(
      name: 'Heritage Frozen Vegetables',
      tags: ['frozen', 'vegetables', 'produce', 'side dish', 'healthy'],
    ),
  ],
  'I': [
    Product(
      name: 'Island Farms Yogurt',
      tags: ['dairy', 'yogurt', 'breakfast', 'snacks', 'west coast'],
    ),
    Product(
      name: 'Iögo Yogurt',
      tags: ['dairy', 'yogurt', 'breakfast', 'probiotics', 'snacks'],
    ),
    Product(
      name: 'Imperial Margarine',
      tags: ['margarine', 'spread', 'baking', 'cooking', 'butter substitute'],
    ),
    Product(
      name: 'Irresistibles Maple Cookies',
      tags: ['cookies', 'maple', 'snacks', 'dessert', 'canadian'],
    ),
    Product(
      name: 'Italpasta',
      tags: ['pasta', 'italian', 'spaghetti', 'dinner', 'noodles'],
    ),
    Product(
      name: 'International Delight Creamer',
      tags: ['creamer', 'coffee', 'dairy', 'beverages', 'flavored'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Imagine Organic Soup',
      tags: ['soup', 'organic', 'healthy', 'quick meal', 'vegetables'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Indian Life Samosas',
      tags: ['frozen', 'indian', 'appetizers', 'ethnic', 'vegetarian'],
    ),
  ],
  'J': [
    Product(
      name: 'Janes Pub Style Chicken',
      tags: ['frozen', 'chicken', 'dinner', 'quick meals', 'meat'],
    ),
    Product(
      name: 'Janes Chicken Nuggets',
      tags: ['chicken', 'frozen', 'kids', 'quick meal', 'nuggets'],
    ),
    Product(
      name: 'Johnston\'s Bacon',
      tags: ['meat', 'bacon', 'breakfast', 'pork', 'protein'],
    ),
    Product(
      name: 'J.M. Schneider Sausages',
      tags: ['meat', 'sausages', 'breakfast', 'protein', 'pork'],
    ),
    Product(
      name: 'Jif Peanut Butter',
      tags: ['peanut butter', 'spreads', 'sandwich', 'breakfast', 'protein'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Just Us! Coffee',
      tags: ['coffee', 'organic', 'fair trade', 'beverages', 'drinks'],
    ),
    Product(
      name: 'Jordan\'s Morning Crisp Cereal',
      tags: ['cereal', 'breakfast', 'healthy', 'granola', 'crunchy'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Johnvince Foods Nuts',
      tags: ['nuts', 'snacks', 'trail mix', 'protein', 'healthy'],
    ),
  ],
  'K': [
    Product(
      name: 'Kawartha Dairy Ice Cream',
      tags: ['ice cream', 'dairy', 'dessert', 'frozen', 'treats'],
    ),
    Product(
      name: 'Kraft Dinner Original',
      tags: ['pasta', 'mac and cheese', 'dinner', 'quick meals', 'kraft'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Kraft Peanut Butter',
      tags: ['spreads', 'peanut butter', 'sandwich', 'breakfast', 'snacks'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'KitKat Chocolate Bar',
      tags: ['chocolate', 'candy', 'snacks', 'nestle', 'confectionery'],
    ),
    Product(
      name: 'Kellogg\'s Rice Krispies',
      tags: ['cereal', 'breakfast', 'rice', 'kids', 'snap crackle pop'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Kellogg\'s Corn Flakes',
      tags: ['cereal', 'breakfast', 'corn', 'classic', 'family'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Knorr Soup Mix',
      tags: ['soup', 'mix', 'dry goods', 'quick meal', 'cooking'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Kernels Popcorn',
      tags: ['popcorn', 'snacks', 'movie', 'treats', 'sweet'],
    ),
  ],
  'L': [
    Product(
      name: 'Lactantia Butter',
      tags: ['dairy', 'butter', 'baking', 'cooking', 'spreads'],
    ),
    Product(
      name: 'Liberté Greek Yogurt',
      tags: ['dairy', 'yogurt', 'greek yogurt', 'breakfast', 'healthy'],
    ),
    Product(
      name: 'Laura Secord Chocolate',
      tags: ['chocolate', 'candy', 'confectionery', 'gifts', 'treats'],
    ),
    Product(
      name: 'Lay\'s Potato Chips',
      tags: ['chips', 'snacks', 'potato chips', 'salty', 'party food'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Lantic Sugar',
      tags: ['sugar', 'baking', 'sweetener', 'pantry staple', 'cooking'],
    ),
    Product(
      name: 'Loney\'s Maple Syrup',
      tags: ['maple syrup', 'breakfast', 'canadian', 'sweetener', 'natural'],
    ),
    Product(
      name: 'Leclerc Cookies',
      tags: ['cookies', 'biscuits', 'snacks', 'sweet', 'treats'],
    ),
    Product(
      name: 'Lipton Tea',
      tags: ['tea', 'beverages', 'hot drinks', 'breakfast', 'caffeine'],
      alwaysCanadian: false,
    ),
  ],
  'M': [
    Product(
      name: 'Maple Leaf Bacon',
      tags: ['meat', 'bacon', 'breakfast', 'pork', 'protein'],
    ),
    Product(
      name: 'McCain Superfries',
      tags: ['frozen', 'fries', 'potatoes', 'side dish', 'dinner'],
    ),
    Product(
      name: 'McCain Deep\'n Delicious Cake',
      tags: ['dessert', 'cake', 'frozen', 'chocolate', 'treats'],
    ),
    Product(
      name: 'MacLaren\'s Imperial Cheese',
      tags: ['dairy', 'cheese', 'spreadable', 'snacks', 'appetizer'],
    ),
    Product(
      name: 'Minute Maid Orange Juice',
      tags: ['juice', 'beverages', 'breakfast', 'orange', 'drinks'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Mr. Christie Cookies',
      tags: ['cookies', 'snacks', 'treats', 'biscuits', 'dessert'],
    ),
    Product(
      name: 'Maple Lodge Farms Chicken',
      tags: ['meat', 'chicken', 'protein', 'poultry', 'dinner'],
    ),
    Product(
      name: 'Mott\'s Clamato',
      tags: ['beverages', 'tomato juice', 'caesar', 'drinks', 'mixer'],
    ),
  ],
  'N': [
    Product(
      name: 'Naya Spring Water',
      tags: ['water', 'beverages', 'bottled water', 'drinks', 'spring water'],
    ),
    Product(
      name: 'Natrel Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Nature Valley Granola Bars',
      tags: ['granola bars', 'snacks', 'crunchy', 'healthy', 'oats'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Neilson Chocolate Milk',
      tags: ['dairy', 'milk', 'chocolate', 'beverages', 'drinks'],
    ),
    Product(
      name: 'Nestlé Coffee Crisp',
      tags: ['chocolate', 'candy', 'coffee', 'treats', 'bar'],
    ),
    Product(
      name: 'Nescafé Instant Coffee',
      tags: ['coffee', 'instant', 'beverages', 'caffeine', 'hot drinks'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Nordica Cottage Cheese',
      tags: ['dairy', 'cottage cheese', 'protein', 'healthy', 'breakfast'],
    ),
  ],
  'O': [
    Product(
      name: 'Old Dutch Potato Chips',
      tags: ['snacks', 'chips', 'potato chips', 'party food', 'salty'],
    ),
    Product(
      name: 'Olivieri Fresh Pasta',
      tags: ['pasta', 'fresh', 'refrigerated', 'italian', 'dinner'],
    ),
    Product(
      name: 'Oasis Orange Juice',
      tags: ['juice', 'beverages', 'breakfast', 'orange', 'drinks'],
    ),
    Product(
      name: 'Oreo Cookies',
      tags: ['cookies', 'chocolate', 'snacks', 'treats', 'sandwich cookies'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Old El Paso Taco Kit',
      tags: ['mexican', 'taco', 'dinner kit', 'tex-mex', 'quick meal'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Ocean\'s Tuna',
      tags: ['canned', 'fish', 'tuna', 'protein', 'sandwich'],
    ),
    Product(
      name: 'Organic Meadow Milk',
      tags: ['dairy', 'milk', 'organic', 'beverages', 'breakfast'],
    ),
    Product(
      name: 'Olympic Yogurt',
      tags: ['dairy', 'yogurt', 'breakfast', 'greek', 'protein'],
    ),
  ],
  'P': [
    Product(
      name: 'Piller\'s Deli Meat',
      tags: ['deli', 'meat', 'cold cuts', 'sandwich', 'protein'],
    ),
    Product(
      name: 'POM Bread',
      tags: ['bread', 'baked goods', 'bakery', 'quebec', 'sandwich'],
    ),
    Product(
      name: 'President\'s Choice Decadent Chocolate Chip Cookies',
      tags: ['cookies', 'chocolate chip', 'dessert', 'treats', 'snacks'],
    ),
    Product(
      name: 'Pure Maple Syrup',
      tags: ['maple syrup', 'sweetener', 'breakfast', 'natural', 'canadian'],
    ),
    Product(
      name: 'Pepperidge Farm Goldfish',
      tags: ['crackers', 'snacks', 'kids', 'cheese', 'party'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Philadelphia Cream Cheese',
      tags: ['cream cheese', 'dairy', 'spreads', 'bagel', 'baking'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Pizza Pops',
      tags: ['frozen', 'pizza', 'snacks', 'quick meals', 'microwavable'],
    ),
    Product(
      name: 'Primo Pasta Sauce',
      tags: ['sauce', 'pasta', 'tomato', 'italian', 'dinner'],
    ),
  ],
  'Q': [
    Product(
      name: 'Quebec Pure Maple Syrup',
      tags: ['maple syrup', 'sweetener', 'breakfast', 'natural', 'canadian'],
    ),
    Product(
      name: 'Quaker Oats',
      tags: ['oats', 'breakfast', 'cereal', 'porridge', 'healthy'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Quaker Harvest Crunch',
      tags: ['cereal', 'granola', 'breakfast', 'crunchy', 'healthy'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Quaker Chewy Granola Bars',
      tags: ['granola bars', 'snacks', 'lunch', 'kids', 'chewy'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Quebec Classique Cheese',
      tags: ['cheese', 'dairy', 'quebec', 'artisanal', 'appetizer'],
    ),
    Product(
      name: 'Queen Helene Cocoa Butter',
      tags: [
        'skincare',
        'beauty',
        'body lotion',
        'cocoa butter',
        'moisturizer'
      ],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Que Pasa Tortilla Chips',
      tags: ['chips', 'organic', 'tortilla chips', 'snacks', 'mexican'],
    ),
    Product(
      name: 'Quality Street Chocolates',
      tags: ['chocolate', 'candy', 'assortment', 'gifts', 'nestle'],
      alwaysCanadian: false,
    ),
  ],
  'R': [
    Product(
      name: 'Rogers Sugar',
      tags: ['sugar', 'sweetener', 'baking', 'pantry staple', 'cooking'],
    ),
    Product(
      name: 'Royale Tissues',
      tags: ['paper', 'tissues', 'household', 'hygiene', 'health'],
    ),
    Product(
      name: 'Robin Hood Flour',
      tags: ['flour', 'baking', 'pantry staple', 'bread', 'cooking'],
    ),
    Product(
      name: 'Redpath Sugar',
      tags: ['sugar', 'sweetener', 'baking', 'pantry staple', 'cooking'],
    ),
    Product(
      name: 'Red Rose Tea',
      tags: ['tea', 'beverages', 'breakfast', 'drinks', 'hot beverages'],
    ),
    Product(
      name: 'Ragu Pasta Sauce',
      tags: ['sauce', 'pasta', 'italian', 'tomato', 'dinner'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Rice Krispies Squares',
      tags: ['cereal bars', 'snacks', 'marshmallow', 'treats', 'kids'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Richardson Canola Oil',
      tags: ['oil', 'cooking', 'baking', 'canola', 'pantry staple'],
    ),
  ],
  'S': [
    Product(
      name: 'Saputo Cheese',
      tags: ['dairy', 'cheese', 'mozzarella', 'pizza', 'italian'],
    ),
    Product(
      name: 'Schneiders Hot Dogs',
      tags: ['meat', 'sausages', 'hot dogs', 'bbq', 'dinner'],
    ),
    Product(
      name: 'St-Hubert BBQ Sauce',
      tags: ['sauce', 'condiments', 'bbq', 'quebec', 'chicken'],
    ),
    Product(
      name: 'Smarties',
      tags: ['candy', 'chocolate', 'snacks', 'treats', 'nestle'],
    ),
    Product(
      name: 'Stouffer\'s Frozen Meals',
      tags: ['frozen', 'dinner', 'quick meal', 'entree', 'convenience'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Selection Crackers',
      tags: ['crackers', 'snacks', 'appetizers', 'party food', 'biscuits'],
    ),
    Product(
      name: 'Sealtest Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Sun-Maid Raisins',
      tags: ['dried fruit', 'raisins', 'snacks', 'baking', 'healthy'],
      alwaysCanadian: false,
    ),
  ],
  'T': [
    Product(
      name: 'Tim Hortons Coffee',
      tags: ['coffee', 'beverages', 'canadian', 'drinks', 'caffeine'],
    ),
    Product(
      name: 'Tetley Tea',
      tags: ['tea', 'beverages', 'drinks', 'breakfast', 'hot drinks'],
    ),
    Product(
      name: 'Tre Stelle Cheese',
      tags: ['dairy', 'cheese', 'italian', 'ricotta', 'mozzarella'],
    ),
    Product(
      name: 'Tropicana Orange Juice',
      tags: ['juice', 'beverages', 'breakfast', 'orange', 'drinks'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Tostitos Tortilla Chips',
      tags: ['chips', 'snacks', 'tortilla chips', 'party food', 'salsa'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Terra Bread',
      tags: ['bread', 'artisan', 'bakery', 'whole grain', 'organic'],
    ),
    Product(
      name: 'Trident Gum',
      tags: ['gum', 'candy', 'breath mint', 'dental', 'sugar free'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Two Bite Brownies',
      tags: ['dessert', 'brownies', 'chocolate', 'treats', 'snacks'],
    ),
  ],
  'U': [
    Product(
      name: 'Unico Tomato Sauce',
      tags: ['sauce', 'tomatoes', 'italian', 'pasta sauce', 'cooking'],
    ),
    Product(
      name: 'Unico Beans',
      tags: ['beans', 'canned goods', 'legumes', 'protein', 'pantry staple'],
    ),
    Product(
      name: 'Uncle Ben\'s Rice',
      tags: ['rice', 'grains', 'side dish', 'dinner', 'quick cook'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Udi\'s Gluten Free Bread',
      tags: ['bread', 'gluten-free', 'specialty diet', 'sandwich', 'bakery'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Ultima Replenisher',
      tags: [
        'beverages',
        'electrolytes',
        'health',
        'sports drink',
        'hydration'
      ],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Upper Canada Cheese',
      tags: ['cheese', 'artisanal', 'ontario', 'dairy', 'premium'],
    ),
    Product(
      name: 'Urban Hippie Granola',
      tags: ['granola', 'breakfast', 'cereal', 'organic', 'healthy'],
    ),
    Product(
      name: 'Utoffeea Toffee',
      tags: ['candy', 'toffee', 'treats', 'dessert', 'gifts'],
    ),
  ],
  'V': [
    Product(
      name: 'Vachon Jos Louis',
      tags: ['snacks', 'dessert', 'cakes', 'treats', 'chocolate'],
    ),
    Product(
      name: 'VH Sauces',
      tags: ['sauces', 'asian', 'stir fry', 'condiments', 'cooking'],
    ),
    Product(
      name: 'Villaggio Bread',
      tags: ['bread', 'italian', 'bakery', 'sandwich', 'fresh'],
    ),
    Product(
      name: 'Viau Milano Salami',
      tags: ['deli', 'meat', 'salami', 'sandwich', 'charcuterie'],
    ),
    Product(
      name: 'Vita Soy Milk',
      tags: [
        'non-dairy',
        'soy milk',
        'beverages',
        'plant-based',
        'dairy alternative'
      ],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Voortman Cookies',
      tags: ['cookies', 'wafers', 'snacks', 'dessert', 'treats'],
    ),
    Product(
      name: 'Valley Farms Frozen Vegetables',
      tags: ['vegetables', 'frozen', 'produce', 'side dish', 'healthy'],
    ),
    Product(
      name: 'Van Houtte Coffee',
      tags: ['coffee', 'beverages', 'quebec', 'caffeine', 'drinks'],
    ),
  ],
  'W': [
    Product(
      name: 'Weston Bread',
      tags: ['bread', 'baked goods', 'bakery', 'sandwich', 'breakfast'],
    ),
    Product(
      name: 'Western Family Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Wow Butter',
      tags: [
        'spreads',
        'peanut-free',
        'school safe',
        'sandwich',
        'allergy friendly'
      ],
    ),
    Product(
      name: 'Windsor Salt',
      tags: ['salt', 'seasoning', 'cooking', 'baking', 'pantry staple'],
    ),
    Product(
      name: 'Wheat Thins',
      tags: ['crackers', 'snacks', 'wheat', 'appetizers', 'party food'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Wonder Bread',
      tags: ['bread', 'white bread', 'sandwich', 'bakery', 'soft'],
    ),
    Product(
      name: 'Welch\'s Grape Juice',
      tags: ['juice', 'beverages', 'grape', 'drinks', 'fruit'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Werther\'s Original Candy',
      tags: ['candy', 'caramel', 'treats', 'sweets', 'hard candy'],
      alwaysCanadian: false,
    ),
  ],
  'X': [
    Product(
      name: 'XL Energy Drink',
      tags: ['energy drink', 'beverages', 'caffeine', 'drinks', 'soda'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Xtra Dish Soap',
      tags: ['cleaning', 'dish soap', 'kitchen', 'household', 'detergent'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Xavier Chocolates',
      tags: ['chocolate', 'artisanal', 'premium', 'confectionery', 'gifts'],
    ),
    Product(
      name: 'Xtreme Candy',
      tags: ['candy', 'sour', 'kids', 'treats', 'sweets'],
      alwaysCanadian: false,
    ),
  ],
  'Y': [
    Product(
      name: 'Yoplait Yogurt',
      tags: ['dairy', 'yogurt', 'breakfast', 'snacks', 'fruit'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Yves Veggie Cuisine',
      tags: [
        'vegetarian',
        'meat alternative',
        'protein',
        'plant-based',
        'healthy'
      ],
    ),
    Product(
      name: 'Yorkshire Tea',
      tags: ['tea', 'beverages', 'british', 'hot drinks', 'breakfast'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Yakult Probiotic Drink',
      tags: ['dairy', 'probiotic', 'digestive health', 'drinks', 'japanese'],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Yellow Barn Cheese',
      tags: ['cheese', 'artisanal', 'dairy', 'local', 'organic'],
    ),
    Product(
      name: 'Yogurt In A Tube',
      tags: ['dairy', 'yogurt', 'kids', 'snacks', 'portable'],
    ),
    Product(
      name: 'Yukon Gold Potatoes',
      tags: ['produce', 'potatoes', 'vegetables', 'side dish', 'canadian'],
    ),
    Product(
      name: 'Yellow Label Tea',
      tags: ['tea', 'beverages', 'hot drinks', 'breakfast', 'lipton'],
      alwaysCanadian: false,
    ),
  ],
  'Z': [
    Product(
      name: 'Zoodles',
      tags: ['pasta', 'canned', 'kids', 'quick meal', 'shapes'],
    ),
    Product(
      name: 'Zing Stevia Sweetener',
      tags: [
        'sweetener',
        'sugar alternative',
        'natural',
        'zero calorie',
        'baking'
      ],
    ),
    Product(
      name: 'Zavida Coffee',
      tags: ['coffee', 'beverages', 'gourmet', 'caffeine', 'drinks'],
    ),
    Product(
      name: 'Zehrs Milk',
      tags: ['dairy', 'milk', 'beverages', 'breakfast', 'calcium'],
    ),
    Product(
      name: 'Zen Organics Tea',
      tags: ['tea', 'organic', 'beverages', 'herbal', 'relaxation'],
    ),
    Product(
      name: 'Ziggy\'s Fine Foods',
      tags: ['deli', 'specialty', 'gourmet', 'imported', 'european'],
    ),
    Product(
      name: 'Zero Water Filters',
      tags: [
        'water filters',
        'purification',
        'household',
        'drinking water',
        'kitchen'
      ],
      alwaysCanadian: false,
    ),
    Product(
      name: 'Ziploc Bags',
      tags: ['storage', 'household', 'bags', 'kitchen', 'organization'],
      alwaysCanadian: false,
    ),
  ],
};
