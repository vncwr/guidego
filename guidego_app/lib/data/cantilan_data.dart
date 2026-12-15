import '../models/guidego_models.dart';

class AppPhotos {
  AppPhotos._();

  static const String palawan =
      'https://images.unsplash.com/photo-1694854573574-9487bc7b6282?auto=format&fit=crop&w=1200&q=86';
  static const String beach =
      'https://images.unsplash.com/photo-1727926232272-3616c2f3548c?auto=format&fit=crop&w=1200&q=86';
  static const String lagoon =
      'https://images.unsplash.com/photo-1670594729824-7fdaff5c7282?auto=format&fit=crop&w=1200&q=86';
  static const String boat =
      'https://images.unsplash.com/photo-1675397854643-7141a9aca6ad?auto=format&fit=crop&w=1200&q=86';
  static const String river =
      'https://images.unsplash.com/photo-1771767643385-0d329fc614a9?auto=format&fit=crop&w=1200&q=86';
  static const String trail =
      'https://images.unsplash.com/photo-1639526473371-e68e5336df56?auto=format&fit=crop&w=1200&q=86';
  static const String fish =
      'https://images.unsplash.com/photo-1718942899999-b3da4177ee2a?auto=format&fit=crop&w=900&q=84';
  static const String kinilaw =
      'https://images.unsplash.com/photo-1737140789642-9788a3388494?auto=format&fit=crop&w=900&q=84';
  static const String delicacy =
      'https://images.unsplash.com/photo-1718395012128-a6d204223093?auto=format&fit=crop&w=900&q=84';
  static const String coast =
      'https://images.unsplash.com/photo-1518509562904-e7ef99cdcc86?auto=format&fit=crop&w=1200&q=86';
  static const String islandAerial =
      'https://images.unsplash.com/photo-1531761535209-180857e963b9?auto=format&fit=crop&w=1200&q=86';
  static const String waterfall =
      'https://images.unsplash.com/photo-1767167649496-b0945c77ac2d?auto=format&fit=crop&w=1200&q=86';
  static const String mountain =
      'https://images.unsplash.com/photo-1594836381416-5e5b1deca70c?auto=format&fit=crop&w=1200&q=86';
  static const String heritage =
      'https://images.unsplash.com/photo-1494676051766-7a7454d53904?auto=format&fit=crop&w=1200&q=86';
  static const String tradition =
      'https://images.unsplash.com/photo-1489710020360-66e504159b43?auto=format&fit=crop&w=1200&q=86';
}

const List<LocalGuide> cantilanGuides = [
  LocalGuide(
    id: 'mara-dela-cruz',
    name: 'Mara Dela Cruz',
    firstName: 'Mara',
    initials: 'MD',
    palette: AvatarPalette.coral,
    rating: '4.9',
    reviews: 128,
    yearsExperience: 6,
    toursHosted: 86,
    languages: 'English, Filipino, Surigaonon',
    specialty: 'Ayoke Island & coastal tours',
    startingPrice: 1800,
    about:
        'Madayaw! I’m Mara, a Cantilan local and community eco-guide. I grew up exploring our coastline and love introducing visitors to Ayoke Island, local seafood traditions, and the quieter nature spots around town.',
    pills: [
      'English',
      'Filipino',
      'Surigaonon',
      'Ayoke Island',
      'Coastal culture',
    ],
    availableTours: [
      GuideTour(
        id: 'ayoke-coastal-escape',
        durationLabel: 'FULL DAY · 7 HOURS',
        title: 'Ayoke Island Coastal Escape',
        location: 'Ayoke Island, Cantilan',
        image: AppPhotos.boat,
        rating: '4.9',
        maxGuests: 6,
        price: 1800,
      ),
      GuideTour(
        id: 'cantilan-river-food',
        durationLabel: 'HALF DAY · 4 HOURS',
        title: 'Cantilan River & Food Story',
        location: 'Cantilan River, Poblacion',
        image: AppPhotos.river,
        rating: '4.8',
        maxGuests: 5,
        price: 1400,
      ),
    ],
    reviewAuthor: 'Kate L.',
    reviewInitials: 'KL',
    reviewPalette: AvatarPalette.blue,
    reviewRating: '5.0',
    reviewTimeAgo: '2 weeks ago',
    reviewQuote:
        '“Mara made Cantilan feel like home. She handled our boat arrangements, shared local stories, and knew the perfect quiet swimming spot.”',
  ),
  LocalGuide(
    id: 'jun-abad',
    name: 'Jun Abad',
    firstName: 'Jun',
    initials: 'JA',
    palette: AvatarPalette.blue,
    rating: '4.8',
    reviews: 94,
    yearsExperience: 4,
    toursHosted: 72,
    languages: 'English, Cebuano, Surigaonon',
    specialty: 'Nature & river tours',
    startingPrice: 1500,
    about:
        'I lead upland trail walks, mangrove eco-tours, and gentle river paddles around Cantilan. My focus is safe pacing, wildlife spotting, and connecting travelers with rural communities.',
    pills: [
      'English',
      'Cebuano',
      'Surigaonon',
      'River paddling',
      'Upland trails',
    ],
    availableTours: [
      GuideTour(
        id: 'river-nature-paddle',
        durationLabel: 'HALF DAY · 4 HOURS',
        title: 'Cantilan River & Mangrove Paddle',
        location: 'Cantilan River & Estuary',
        image: AppPhotos.river,
        rating: '4.8',
        maxGuests: 5,
        price: 1500,
      ),
      GuideTour(
        id: 'upland-falls-trek',
        durationLabel: 'FULL DAY · 6 HOURS',
        title: 'Forest Falls & Ridge Trek',
        location: 'Cantilan Uplands',
        image: AppPhotos.waterfall,
        rating: '4.7',
        maxGuests: 6,
        price: 1700,
      ),
    ],
    reviewAuthor: 'Marco R.',
    reviewInitials: 'MR',
    reviewPalette: AvatarPalette.gold,
    reviewRating: '4.9',
    reviewTimeAgo: '3 weeks ago',
    reviewQuote:
        '“Jun knew every bend of the Cantilan River and showed us kingfishers we never would have spotted on our own.”',
  ),
  LocalGuide(
    id: 'lina-pimentel',
    name: 'Lina Pimentel',
    firstName: 'Lina',
    initials: 'LP',
    palette: AvatarPalette.gold,
    rating: '4.9',
    reviews: 76,
    yearsExperience: 5,
    toursHosted: 61,
    languages: 'English, Filipino',
    specialty: 'Cantilan food & heritage walks',
    startingPrice: 1650,
    about:
        'Born and raised in Cantilan poblacion, I love sharing the town’s heritage streets, morning public market flavors, and the stories behind Surigaonon dishes like kinilaw and sayongsong.',
    pills: [
      'English',
      'Filipino',
      'Heritage walks',
      'Local food',
      'Public Market',
    ],
    availableTours: [
      GuideTour(
        id: 'market-heritage-walk',
        durationLabel: 'MORNING · 3.5 HOURS',
        title: 'Cantilan Heritage & Food Tasting',
        location: 'Poblacion & Public Market',
        image: AppPhotos.tradition,
        rating: '4.9',
        maxGuests: 6,
        price: 1650,
      ),
      GuideTour(
        id: 'sunset-coast-bites',
        durationLabel: 'AFTERNOON · 4 HOURS',
        title: 'Baluarte Coast & Seafood Grill',
        location: 'Baluarte Beach, Cantilan',
        image: AppPhotos.fish,
        rating: '4.8',
        maxGuests: 6,
        price: 1550,
      ),
    ],
    reviewAuthor: 'Aira S.',
    reviewInitials: 'AS',
    reviewPalette: AvatarPalette.coral,
    reviewRating: '5.0',
    reviewTimeAgo: '1 month ago',
    reviewQuote:
        '“Lina introduced us to vendors at the public market and the best warm sayongsong in town. Unforgettable morning!”',
  ),
];

const List<TouristDestination> cantilanDestinations = [
  TouristDestination(
    id: 'baluarte-beach',
    category: DestinationFilter.beaches,
    name: 'Baluarte Beach',
    image: AppPhotos.beach,
    gallery: [AppPhotos.beach, AppPhotos.coast, AppPhotos.boat],
    location: 'Cantilan coastline',
    distance: '3.2 km away',
    distanceKm: 3.2,
    rating: '4.8',
    eyebrow: 'RELAXED CANTILAN COAST',
    description:
        'An accessible local beach for sunrise walks, swimming, and relaxed family picnics.',
    about:
        'Baluarte Beach offers an easygoing stretch of Cantilan coast where visitors can enjoy the sea without leaving town for the day. Its open shoreline is best visited in the softer morning light, with simple picnic supplies and plenty of drinking water.',
    bestTime: '5:30 AM – 4:30 PM',
    travelTime: '10–15 min by tricycle',
    activities: [
      'Sunrise beach walk',
      'Swimming',
      'Family picnic',
      'Coastal photography',
    ],
    tips:
        'Visit early for cooler weather, check local swimming conditions, and take all litter home.',
  ),
  TouristDestination(
    id: 'dapa-shore',
    category: DestinationFilter.beaches,
    name: 'Dapa Shore',
    image: AppPhotos.coast,
    gallery: [AppPhotos.coast, AppPhotos.beach, AppPhotos.palawan],
    location: 'Coastal Cantilan',
    distance: '5.6 km away',
    distanceKm: 5.6,
    rating: '4.6',
    eyebrow: 'QUIET COASTAL ESCAPE',
    description:
        'A peaceful shoreline stop for sea views, tide-pool exploring, and an unhurried afternoon outdoors.',
    about:
        'Dapa Shore is a low-key coastal stop suited to travelers who prefer open views and a slower pace. Conditions change with the tide, so visitors should ask local residents about the safest areas before entering the water.',
    bestTime: '6:00 AM – 5:00 PM',
    travelTime: '20 min by tricycle',
    activities: [
      'Tide-pool exploring',
      'Beachcombing',
      'Sunset viewing',
      'Picnic',
    ],
    tips: 'Wear reef-safe footwear and avoid exposed rocks during rough weather.',
  ),
  TouristDestination(
    id: 'ayoke-island',
    category: DestinationFilter.islands,
    name: 'Ayoke Island',
    image: AppPhotos.palawan,
    gallery: [AppPhotos.palawan, AppPhotos.islandAerial, AppPhotos.boat],
    location: 'Cantilan, Surigao del Sur',
    distance: '8.4 km away',
    distanceKm: 8.4,
    rating: '4.9',
    eyebrow: 'CANTILAN ISLAND ESCAPE',
    description:
        'A serene offshore island known for clear shallows, coconut-lined shores, and uncrowded coastal scenery.',
    about:
        'Ayoke Island is a quiet coastal escape reached by a short local boat ride from Cantilan. Its palm-fringed shore, clear shallows, and laid-back island atmosphere make it ideal for travelers seeking a less crowded side of Surigao del Sur.',
    bestTime: '6:00 AM – 5:00 PM',
    travelTime: '25–35 min by boat',
    activities: [
      'Island shoreline walk',
      'Swimming',
      'Coastal photography',
      'Picnic by the sea',
    ],
    tips:
        'Coordinate the crossing with a local operator, bring drinking water, and follow leave-no-trace practices.',
  ),
  TouristDestination(
    id: 'general-island',
    category: DestinationFilter.islands,
    name: 'General Island',
    image: AppPhotos.islandAerial,
    gallery: [AppPhotos.islandAerial, AppPhotos.boat, AppPhotos.coast],
    location: 'Off the Cantilan coast',
    distance: '11.2 km away',
    distanceKm: 11.2,
    rating: '4.7',
    eyebrow: 'OFFSHORE ADVENTURE',
    description:
        'An offshore island experience with open-water views, small coves, and locally arranged boat trips.',
    about:
        'General Island rewards prepared visitors with broad sea views and a sense of being away from the busier mainland. Trips depend on weather, tides, and local boat availability, making advance coordination essential.',
    bestTime: '7:00 AM – 3:30 PM',
    travelTime: '35–45 min by boat',
    activities: [
      'Boat sightseeing',
      'Cove exploration',
      'Snorkeling',
      'Island photography',
    ],
    tips:
        'Travel with an accredited local guide and confirm weather and return time before departure.',
  ),
  TouristDestination(
    id: 'cantilan-forest-falls',
    category: DestinationFilter.nature,
    name: 'Cantilan Forest Falls',
    image: AppPhotos.waterfall,
    gallery: [AppPhotos.waterfall, AppPhotos.mountain, AppPhotos.trail],
    location: 'Cantilan uplands',
    distance: '12.8 km away',
    distanceKm: 12.8,
    rating: '4.7',
    eyebrow: 'FOREST WATERFALL TRAIL',
    description:
        'A shaded waterfall and forest pool reached by a locally guided walk through lush upland terrain.',
    about:
        'This sample upland nature stop pairs a forest trek with a refreshing waterfall setting. The trail can become slippery after rain, so visitors should go with a local guide who understands current path and water conditions.',
    bestTime: '7:00 AM – 2:00 PM',
    travelTime: '35 min ride + 40 min walk',
    activities: [
      'Guided forest hike',
      'Waterfall viewing',
      'Nature photography',
      'Birdwatching',
    ],
    tips:
        'Wear grippy footwear, pack light, and postpone the trip during heavy rain.',
  ),
  TouristDestination(
    id: 'parang-view-ridge',
    category: DestinationFilter.nature,
    name: 'Parang View Ridge',
    image: AppPhotos.mountain,
    gallery: [AppPhotos.mountain, AppPhotos.trail, AppPhotos.river],
    location: 'Cantilan mountain foothills',
    distance: '9.7 km away',
    distanceKm: 9.7,
    rating: '4.6',
    eyebrow: 'UPLAND VIEWPOINT',
    description:
        'A green mountain ridge with broad views over Cantilan’s forests, farms, and distant coastline.',
    about:
        'Parang View Ridge is a sample outdoor route designed around Cantilan’s upland scenery. A steady climb leads to open viewpoints, with the best light and coolest temperatures early in the morning.',
    bestTime: '5:30 AM – 10:00 AM',
    travelTime: '25 min ride + 50 min hike',
    activities: [
      'Mountain hiking',
      'Sunrise viewing',
      'Landscape photography',
      'Nature walk',
    ],
    tips:
        'Start early, bring sun protection and water, and use a guide if you are unfamiliar with the route.',
  ),
  TouristDestination(
    id: 'mangrove-eco-trail',
    category: DestinationFilter.nature,
    name: 'Cantilan Mangrove Eco-Trail',
    image: AppPhotos.river,
    gallery: [AppPhotos.river, AppPhotos.trail, AppPhotos.coast],
    location: 'Cantilan estuary',
    distance: '4.1 km away',
    distanceKm: 4.1,
    rating: '4.8',
    eyebrow: 'COASTAL ECOSYSTEM',
    description:
        'A gentle nature experience highlighting mangroves, estuary wildlife, and community conservation.',
    about:
        'The mangrove eco-trail introduces visitors to the plants and wildlife that protect Cantilan’s shoreline. Local interpretation adds context about fisheries, storm protection, and community-led conservation.',
    bestTime: '6:00 AM – 9:00 AM',
    travelTime: '15 min by tricycle',
    activities: [
      'Mangrove walk',
      'Birdwatching',
      'Eco-tour',
      'Wildlife photography',
    ],
    tips: 'Keep voices low around wildlife and stay on marked community paths.',
  ),
  TouristDestination(
    id: 'heritage-walk',
    category: DestinationFilter.cultural,
    name: 'Cantilan Heritage Walk',
    image: AppPhotos.heritage,
    gallery: [AppPhotos.heritage, AppPhotos.tradition, AppPhotos.delicacy],
    location: 'Cantilan poblacion',
    distance: '0.6 km away',
    distanceKm: 0.6,
    rating: '4.8',
    eyebrow: 'STORIES OF THE TOWN',
    description:
        'A guided walk connecting historic town landmarks, community stories, and everyday local life.',
    about:
        'The Cantilan Heritage Walk is a sample self-guided and locally guided route through the poblacion. It brings together civic landmarks, oral histories, and the streets where generations of Cantilangnons have gathered.',
    bestTime: '7:00 AM – 11:00 AM',
    travelTime: 'Walkable from town center',
    activities: [
      'Heritage walk',
      'Local storytelling',
      'Architecture photography',
      'Town plaza visit',
    ],
    tips:
        'Dress respectfully, ask before photographing residents, and support small local shops along the route.',
  ),
  TouristDestination(
    id: 'market-traditions',
    category: DestinationFilter.cultural,
    name: 'Market & Food Traditions',
    image: AppPhotos.tradition,
    gallery: [AppPhotos.tradition, AppPhotos.kinilaw, AppPhotos.delicacy],
    location: 'Cantilan Public Market',
    distance: '0.8 km away',
    distanceKm: 0.8,
    rating: '4.9',
    eyebrow: 'LIVING LOCAL CULTURE',
    description:
        'Meet local vendors and discover fresh catch, kinilaw, sayongsong, and Cantilan’s food traditions.',
    about:
        'Cantilan Public Market offers an approachable way to experience living local culture. A morning visit reveals the town’s fresh seafood, produce, snacks, and conversations, while a guide can explain ingredients and preparation traditions.',
    bestTime: '6:00 AM – 10:00 AM',
    travelTime: '5 min from town center',
    activities: [
      'Guided market tour',
      'Local food tasting',
      'Vendor stories',
      'Cooking demonstration',
    ],
    tips:
        'Bring small bills, ask permission before taking photos, and arrive early for the freshest selection.',
  ),
  TouristDestination(
    id: 'cantilan-river',
    category: DestinationFilter.rivers,
    name: 'Cantilan River',
    image: AppPhotos.river,
    gallery: [AppPhotos.river, AppPhotos.trail, AppPhotos.boat],
    location: 'Cantilan poblacion',
    distance: '1.6 km away',
    distanceKm: 1.6,
    rating: '4.8',
    eyebrow: 'RIVER LIFE IN CANTILAN',
    description:
        'A calm river corridor for paddling, waterside views, and a closer look at community life.',
    about:
        'Cantilan River winds through a landscape shaped by water and community. Visitors can enjoy a quiet riverside walk or arrange a guided paddle while learning about local fishing, plants, and seasonal river conditions.',
    bestTime: '6:00 AM – 4:00 PM',
    travelTime: '8–12 min by tricycle',
    activities: [
      'Guided river paddle',
      'Riverside walk',
      'Birdwatching',
      'Community eco-tour',
    ],
    tips:
        'Use a life vest for water activities and check current and weather conditions with a local guide.',
  ),
  TouristDestination(
    id: 'cabahang-river-bend',
    category: DestinationFilter.rivers,
    name: 'Cabahang River Bend',
    image: AppPhotos.trail,
    gallery: [AppPhotos.trail, AppPhotos.river, AppPhotos.mountain],
    location: 'Rural Cantilan',
    distance: '7.3 km away',
    distanceKm: 7.3,
    rating: '4.6',
    eyebrow: 'QUIET RIVER COUNTRY',
    description:
        'A green rural river bend suited to nature walks, simple picnics, and guided wildlife spotting.',
    about:
        'Cabahang River Bend is a sample rural stop that highlights the quieter waterways beyond the poblacion. Its shaded banks offer a relaxed setting for observing plants and birdlife with a knowledgeable local companion.',
    bestTime: '6:30 AM – 3:30 PM',
    travelTime: '25 min by local transport',
    activities: [
      'Riverbank walk',
      'Picnic',
      'Wildlife spotting',
      'Nature sketching',
    ],
    tips:
        'Stay clear of fast water after rain and respect nearby farms and private property.',
  ),
];

const List<LocalFood> cantilanFoods = [
  LocalFood(
    id: 'kinilaw',
    name: 'Surigao-style Kinilaw',
    categories: ['Local Dishes', 'Seafood'],
    image: AppPhotos.kinilaw,
    place: 'Cantilan Public Market',
    placeDetail: 'Poblacion, Cantilan · approximately 0.8 km away',
    price: '₱120–₱220',
    rating: '4.8',
    reviews: 42,
    eyebrow: 'CANTILAN COASTAL FAVORITE',
    description:
        'Fresh local fish cured in vinegar with ginger, onion, chili, and calamansi.',
    about:
        'Kinilaw celebrates the freshness of the Cantilan coast. Local fish is cut into bite-sized pieces and briefly cured in native vinegar, then balanced with ginger, onion, calamansi, and chili. Ask the vendor which catch arrived that morning for the best experience.',
    bestTime: 'Lunch or merienda',
  ),
  LocalFood(
    id: 'inihaw-na-isda',
    name: 'Inihaw na Isda',
    categories: ['Local Dishes', 'Seafood'],
    image: AppPhotos.fish,
    place: 'Coastal eateries',
    placeDetail: 'Baluarte & Poblacion shoreline · approximately 2.4 km away',
    price: '₱180–₱350',
    rating: '4.7',
    reviews: 35,
    eyebrow: 'CHARCOAL-GRILLED CATCH',
    description:
        'The day’s fresh catch grilled over charcoal and served with a bright local dipping sauce.',
    about:
        'Pulled straight from the morning boats and grilled over hot coconut-shell coals, Inihaw na Isda is a staple of coastal gatherings in Cantilan. Served with soy sauce, calamansi, crushed chili, and steamed rice.',
    bestTime: 'Lunch or early dinner',
  ),
  LocalFood(
    id: 'sayongsong',
    name: 'Sayongsong',
    categories: ['Local Dishes', 'Snacks', 'Delicacies'],
    image: AppPhotos.delicacy,
    place: 'Poblacion bakeries & stalls',
    placeDetail: 'Cantilan town center · approximately 0.5 km away',
    price: '₱20–₱50',
    rating: '4.8',
    reviews: 51,
    eyebrow: 'SURIGAONON HERITAGE TREAT',
    description:
        'A soft Surigaonon rice delicacy made with coconut milk and wrapped in banana leaf.',
    about:
        'A beloved Surigao kakanin shaped into small banana-leaf cones, Sayongsong blends glutinous rice, roasted peanuts, coconut milk, and a subtle hint of calamansi. Enjoy it warm with native coffee during a morning market walk.',
    bestTime: 'Early morning or merienda',
  ),
];

const List<String> foodFilterCategories = [
  'Local Dishes',
  'Seafood',
  'Snacks',
  'Delicacies',
  'Drinks',
];

const List<CantilanActivity> cantilanActivities = [
  CantilanActivity(
    id: 'ayoke-coastal-day',
    name: 'Ayoke Island Coastal Day',
    categories: ['Nature', 'Beach', 'Adventure', 'Sightseeing'],
    image: AppPhotos.palawan,
    location: 'Ayoke Island',
    fullLocation: 'Ayoke Island, Cantilan',
    duration: '5–7 hours',
    level: 'Easy',
    levelNote: 'Family-friendly',
    eyebrow: 'NATURE · BEACH · LOCAL CULTURE',
    description:
        'Boat across from Cantilan for swimming, beach time, and a locally guided island walk.',
    experience:
        'Meet your local boat operator in Cantilan, cross to Ayoke Island, and spend the day swimming, walking the shoreline, taking photos, and enjoying a simple packed lunch. A local guide helps coordinate tides and community access.',
    whatToBring: [
      'Drinking water',
      'Sun protection',
      'Dry bag',
      'Reef-safe sandals',
    ],
    recommendedGuideId: 'mara-dela-cruz',
  ),
  CantilanActivity(
    id: 'cantilan-river-paddle',
    name: 'Cantilan River Nature Paddle',
    categories: ['Nature', 'Adventure', 'Culture'],
    image: AppPhotos.river,
    location: 'Cantilan River',
    fullLocation: 'Cantilan River, Poblacion',
    duration: '2 hours',
    level: 'Beginner',
    levelNote: 'Calm waters',
    eyebrow: 'ECO-TOUR · RIVER LIFE',
    description:
        'Enjoy a calm guided paddle with views of riverside vegetation and community life.',
    experience:
        'Glide along the gentle waters of Cantilan River in the cool morning light. Your guide points out native river plants, wading birds, and everyday fishing traditions along the banks.',
    whatToBring: [
      'Reusable bottle',
      'Light quick-dry shirt',
      'Hat or cap',
      'Waterproof phone pouch',
    ],
    recommendedGuideId: 'jun-abad',
  ),
  CantilanActivity(
    id: 'baluarte-sunrise-walk',
    name: 'Baluarte Sunrise Walk',
    categories: ['Beach', 'Nature', 'Food', 'Sightseeing'],
    image: AppPhotos.beach,
    location: 'Baluarte Beach',
    fullLocation: 'Baluarte Beach, Cantilan',
    duration: '1–2 hours',
    level: 'Easy',
    levelNote: 'All ages welcome',
    eyebrow: 'MORNING COAST · RELAXED PACE',
    description:
        'Start early for soft coastal light, a quiet beach walk, and local breakfast nearby.',
    experience:
        'Arrive just before first light to watch the Philippine Sea glow along Baluarte’s calm shoreline. Pair the unhurried walk with freshly made sayongsong and native coffee back in town.',
    whatToBring: [
      'Comfortable sandals',
      'Camera or phone',
      'Light jacket',
      'Small bills for snacks',
    ],
    recommendedGuideId: 'lina-pimentel',
  ),
];

const List<String> activityFilterCategories = [
  'Nature',
  'Beach',
  'Adventure',
  'Culture',
  'Food',
  'Sightseeing',
];

const List<ChatMessage> initialAiChatMessages = [
  ChatMessage(
    isUser: false,
    text:
        'Hi! I’m GuideGo AI. I can help you discover the best places, food, activities, and local guides in Cantilan.',
  ),
  ChatMessage(
    isUser: false,
    text:
        'Ayoke Island is a great match. It’s about 8.4 km from town, rated 4.9, and ideal for swimming and coastal photography. Mara Dela Cruz is available from ₱1,800.',
  ),
];

const List<ChatMessage> initialAiConversation = [
  ChatMessage(
    isUser: false,
    text:
        'Hi! I’m GuideGo AI. I can help you discover the best places, food, activities, and local guides in Cantilan.',
  ),
  ChatMessage(
    isUser: true,
    text: 'I’d love a quiet island near Cantilan with a local guide.',
  ),
  ChatMessage(
    isUser: false,
    text:
        'Ayoke Island is a great match. It’s about 8.4 km from town, rated 4.9, and ideal for swimming and coastal photography. Mara Dela Cruz is available from ₱1,800.',
  ),
];

const List<String> aiPromptSuggestions = [
  'What tourist spots should I visit?',
  'What can I do in Cantilan?',
  'What local food should I try?',
  'Recommend a place near me.',
  'Find me a local guide.',
  'Plan a day trip in Cantilan.',
];

String generateCantilanAiReply(String input) {
  final q = input.toLowerCase();
  if (q.contains('food') || q.contains('eat') || q.contains('dish')) {
    return 'Try Surigao-style Kinilaw at Cantilan Public Market (₱120–₱220), charcoal-grilled Inihaw na Isda along the coast, and warm Sayongsong wrapped in banana leaf for merienda!';
  }
  if (q.contains('guide') || q.contains('book')) {
    return 'We have 3 featured verified local guides: Mara Dela Cruz for Ayoke Island (from ₱1,800), Jun Abad for river & upland eco-tours (from ₱1,500), and Lina Pimentel for heritage & food walks (from ₱1,650).';
  }
  if (q.contains('day trip') || q.contains('plan') || q.contains('itinerary')) {
    return 'Great Cantilan day trip: 6:00 AM sunrise walk at Baluarte Beach → 7:30 AM Sayongsong & market visit → 9:00 AM boat crossing to Ayoke Island → 4:30 PM charcoal-grilled seafood back on the coast.';
  }
  if (q.contains('near') || q.contains('close')) {
    return 'Closest spots to Cantilan poblacion: Cantilan Heritage Walk (0.6 km), Cantilan Public Market (0.8 km), Cantilan River (1.6 km), and Baluarte Beach (3.2 km).';
  }
  if (q.contains('do') || q.contains('activit')) {
    return 'Top activities in Cantilan include an Ayoke Island Coastal Day (5–7 hrs), a calm Cantilan River Nature Paddle (2 hrs), and a Baluarte Sunrise Walk (1–2 hrs).';
  }
  return 'Cantilan’s top picks are Ayoke Island (4.9★) for clear offshore shallows, Baluarte Beach (4.8★) for easy morning swims, and Cantilan River (4.8★) for a calm guided paddle. Tap the card below to explore!';
}

const List<ChatMessage> initialGuideChatMessages = [
  ChatMessage(
    isUser: false,
    text:
        'Hi Jamie! I’m excited to show you Ayoke Island. I’ve confirmed your booking for June 18.',
  ),
  ChatMessage(
    isUser: true,
    text: 'Hi Mara! We’re excited too. Is there anything we should bring?',
  ),
  ChatMessage(
    isUser: false,
    text:
        'Bring sunscreen, a reusable water bottle, and sandals. I’ll take care of the rest, including snorkeling gear.',
  ),
];
