import { useEffect, useMemo, useState } from "react";

type Screen =
  | "splash"
  | "login"
  | "register"
  | "home"
  | "explore"
  | "destination"
  | "ai"
  | "guides"
  | "guide"
  | "booking"
  | "confirmed"
  | "guideChat"
  | "bookings"
  | "food"
  | "foodDetail"
  | "activities"
  | "activityDetail"
  | "map"
  | "favorites"
  | "profile";

type IconName =
  | "home"
  | "compass"
  | "sparkles"
  | "calendar"
  | "user"
  | "pin"
  | "search"
  | "arrow"
  | "heart"
  | "star"
  | "map"
  | "filter"
  | "sliders"
  | "clock"
  | "users"
  | "language"
  | "shield"
  | "check"
  | "send"
  | "paperclip"
  | "image"
  | "location"
  | "chevron"
  | "bell"
  | "settings"
  | "help"
  | "info"
  | "logout"
  | "eye"
  | "google"
  | "plus"
  | "minus"
  | "message";

const photos = {
  palawan:
    "https://images.unsplash.com/photo-1694854573574-9487bc7b6282?auto=format&fit=crop&w=1200&q=86",
  beach:
    "https://images.unsplash.com/photo-1727926232272-3616c2f3548c?auto=format&fit=crop&w=1200&q=86",
  lagoon:
    "https://images.unsplash.com/photo-1670594729824-7fdaff5c7282?auto=format&fit=crop&w=1200&q=86",
  boat:
    "https://images.unsplash.com/photo-1675397854643-7141a9aca6ad?auto=format&fit=crop&w=1200&q=86",
  river:
    "https://images.unsplash.com/photo-1771767643385-0d329fc614a9?auto=format&fit=crop&w=1200&q=86",
  trail:
    "https://images.unsplash.com/photo-1639526473371-e68e5336df56?auto=format&fit=crop&w=1200&q=86",
  fish:
    "https://images.unsplash.com/photo-1718942899999-b3da4177ee2a?auto=format&fit=crop&w=900&q=84",
  kinilaw:
    "https://images.unsplash.com/photo-1737140789642-9788a3388494?auto=format&fit=crop&w=900&q=84",
  delicacy:
    "https://images.unsplash.com/photo-1718395012128-a6d204223093?auto=format&fit=crop&w=900&q=84",
  coast:
    "https://images.unsplash.com/photo-1518509562904-e7ef99cdcc86?auto=format&fit=crop&w=1200&q=86",
  islandAerial:
    "https://images.unsplash.com/photo-1531761535209-180857e963b9?auto=format&fit=crop&w=1200&q=86",
  waterfall:
    "https://images.unsplash.com/photo-1767167649496-b0945c77ac2d?auto=format&fit=crop&w=1200&q=86",
  mountain:
    "https://images.unsplash.com/photo-1594836381416-5e5b1deca70c?auto=format&fit=crop&w=1200&q=86",
  heritage:
    "https://images.unsplash.com/photo-1494676051766-7a7454d53904?auto=format&fit=crop&w=1200&q=86",
  tradition:
    "https://images.unsplash.com/photo-1489710020360-66e504159b43?auto=format&fit=crop&w=1200&q=86",
};

const guides = [
  {
    name: "Mara Dela Cruz",
    initials: "MD",
    color: "avatar-coral",
    rating: "4.9",
    reviews: 128,
    tours: 86,
    languages: "English, Filipino, Surigaonon",
    specialty: "Ayoke Island & coastal tours",
    price: "₱1,800",
  },
  {
    name: "Jun Abad",
    initials: "JA",
    color: "avatar-blue",
    rating: "4.8",
    reviews: 94,
    tours: 72,
    languages: "English, Cebuano, Surigaonon",
    specialty: "Nature & river tours",
    price: "₱1,500",
  },
  {
    name: "Lina Pimentel",
    initials: "LP",
    color: "avatar-gold",
    rating: "4.9",
    reviews: 76,
    tours: 61,
    languages: "English, Filipino",
    specialty: "Cantilan food & heritage walks",
    price: "₱1,650",
  },
];

type DestinationCategory = "Beaches" | "Islands" | "Nature" | "Cultural" | "Rivers";
type DestinationFilter = "All Spots" | DestinationCategory;

type TouristDestination = {
  id: string;
  category: DestinationCategory;
  name: string;
  image: string;
  gallery: string[];
  location: string;
  distance: string;
  rating: string;
  eyebrow: string;
  description: string;
  about: string;
  bestTime: string;
  travelTime: string;
  activities: string[];
  tips: string;
};

const touristDestinations: TouristDestination[] = [
  {
    id: "baluarte-beach",
    category: "Beaches",
    name: "Baluarte Beach",
    image: photos.beach,
    gallery: [photos.beach, photos.coast, photos.boat],
    location: "Cantilan coastline",
    distance: "3.2 km away",
    rating: "4.8",
    eyebrow: "RELAXED CANTILAN COAST",
    description: "An accessible local beach for sunrise walks, swimming, and relaxed family picnics.",
    about: "Baluarte Beach offers an easygoing stretch of Cantilan coast where visitors can enjoy the sea without leaving town for the day. Its open shoreline is best visited in the softer morning light, with simple picnic supplies and plenty of drinking water.",
    bestTime: "5:30 AM – 4:30 PM",
    travelTime: "10–15 min by tricycle",
    activities: ["Sunrise beach walk", "Swimming", "Family picnic", "Coastal photography"],
    tips: "Visit early for cooler weather, check local swimming conditions, and take all litter home.",
  },
  {
    id: "dapa-shore",
    category: "Beaches",
    name: "Dapa Shore",
    image: photos.coast,
    gallery: [photos.coast, photos.beach, photos.palawan],
    location: "Coastal Cantilan",
    distance: "5.6 km away",
    rating: "4.6",
    eyebrow: "QUIET COASTAL ESCAPE",
    description: "A peaceful shoreline stop for sea views, tide-pool exploring, and an unhurried afternoon outdoors.",
    about: "Dapa Shore is a low-key coastal stop suited to travelers who prefer open views and a slower pace. Conditions change with the tide, so visitors should ask local residents about the safest areas before entering the water.",
    bestTime: "6:00 AM – 5:00 PM",
    travelTime: "20 min by tricycle",
    activities: ["Tide-pool exploring", "Beachcombing", "Sunset viewing", "Picnic"],
    tips: "Wear reef-safe footwear and avoid exposed rocks during rough weather.",
  },
  {
    id: "ayoke-island",
    category: "Islands",
    name: "Ayoke Island",
    image: photos.palawan,
    gallery: [photos.palawan, photos.islandAerial, photos.boat],
    location: "Cantilan, Surigao del Sur",
    distance: "8.4 km away",
    rating: "4.9",
    eyebrow: "CANTILAN ISLAND ESCAPE",
    description: "A serene offshore island known for clear shallows, coconut-lined shores, and uncrowded coastal scenery.",
    about: "Ayoke Island is a quiet coastal escape reached by a short local boat ride from Cantilan. Its palm-fringed shore, clear shallows, and laid-back island atmosphere make it ideal for travelers seeking a less crowded side of Surigao del Sur.",
    bestTime: "6:00 AM – 5:00 PM",
    travelTime: "25–35 min by boat",
    activities: ["Island shoreline walk", "Swimming", "Coastal photography", "Picnic by the sea"],
    tips: "Coordinate the crossing with a local operator, bring drinking water, and follow leave-no-trace practices.",
  },
  {
    id: "general-island",
    category: "Islands",
    name: "General Island",
    image: photos.islandAerial,
    gallery: [photos.islandAerial, photos.boat, photos.coast],
    location: "Off the Cantilan coast",
    distance: "11.2 km away",
    rating: "4.7",
    eyebrow: "OFFSHORE ADVENTURE",
    description: "An offshore island experience with open-water views, small coves, and locally arranged boat trips.",
    about: "General Island rewards prepared visitors with broad sea views and a sense of being away from the busier mainland. Trips depend on weather, tides, and local boat availability, making advance coordination essential.",
    bestTime: "7:00 AM – 3:30 PM",
    travelTime: "35–45 min by boat",
    activities: ["Boat sightseeing", "Cove exploration", "Snorkeling", "Island photography"],
    tips: "Travel with an accredited local guide and confirm weather and return time before departure.",
  },
  {
    id: "cantilan-forest-falls",
    category: "Nature",
    name: "Cantilan Forest Falls",
    image: photos.waterfall,
    gallery: [photos.waterfall, photos.mountain, photos.trail],
    location: "Cantilan uplands",
    distance: "12.8 km away",
    rating: "4.7",
    eyebrow: "FOREST WATERFALL TRAIL",
    description: "A shaded waterfall and forest pool reached by a locally guided walk through lush upland terrain.",
    about: "This sample upland nature stop pairs a forest trek with a refreshing waterfall setting. The trail can become slippery after rain, so visitors should go with a local guide who understands current path and water conditions.",
    bestTime: "7:00 AM – 2:00 PM",
    travelTime: "35 min ride + 40 min walk",
    activities: ["Guided forest hike", "Waterfall viewing", "Nature photography", "Birdwatching"],
    tips: "Wear grippy footwear, pack light, and postpone the trip during heavy rain.",
  },
  {
    id: "parang-view-ridge",
    category: "Nature",
    name: "Parang View Ridge",
    image: photos.mountain,
    gallery: [photos.mountain, photos.trail, photos.river],
    location: "Cantilan mountain foothills",
    distance: "9.7 km away",
    rating: "4.6",
    eyebrow: "UPLAND VIEWPOINT",
    description: "A green mountain ridge with broad views over Cantilan’s forests, farms, and distant coastline.",
    about: "Parang View Ridge is a sample outdoor route designed around Cantilan’s upland scenery. A steady climb leads to open viewpoints, with the best light and coolest temperatures early in the morning.",
    bestTime: "5:30 AM – 10:00 AM",
    travelTime: "25 min ride + 50 min hike",
    activities: ["Mountain hiking", "Sunrise viewing", "Landscape photography", "Nature walk"],
    tips: "Start early, bring sun protection and water, and use a guide if you are unfamiliar with the route.",
  },
  {
    id: "mangrove-eco-trail",
    category: "Nature",
    name: "Cantilan Mangrove Eco-Trail",
    image: photos.river,
    gallery: [photos.river, photos.trail, photos.coast],
    location: "Cantilan estuary",
    distance: "4.1 km away",
    rating: "4.8",
    eyebrow: "COASTAL ECOSYSTEM",
    description: "A gentle nature experience highlighting mangroves, estuary wildlife, and community conservation.",
    about: "The mangrove eco-trail introduces visitors to the plants and wildlife that protect Cantilan’s shoreline. Local interpretation adds context about fisheries, storm protection, and community-led conservation.",
    bestTime: "6:00 AM – 9:00 AM",
    travelTime: "15 min by tricycle",
    activities: ["Mangrove walk", "Birdwatching", "Eco-tour", "Wildlife photography"],
    tips: "Keep voices low around wildlife and stay on marked community paths.",
  },
  {
    id: "heritage-walk",
    category: "Cultural",
    name: "Cantilan Heritage Walk",
    image: photos.heritage,
    gallery: [photos.heritage, photos.tradition, photos.delicacy],
    location: "Cantilan poblacion",
    distance: "0.6 km away",
    rating: "4.8",
    eyebrow: "STORIES OF THE TOWN",
    description: "A guided walk connecting historic town landmarks, community stories, and everyday local life.",
    about: "The Cantilan Heritage Walk is a sample self-guided and locally guided route through the poblacion. It brings together civic landmarks, oral histories, and the streets where generations of Cantilangnons have gathered.",
    bestTime: "7:00 AM – 11:00 AM",
    travelTime: "Walkable from town center",
    activities: ["Heritage walk", "Local storytelling", "Architecture photography", "Town plaza visit"],
    tips: "Dress respectfully, ask before photographing residents, and support small local shops along the route.",
  },
  {
    id: "market-traditions",
    category: "Cultural",
    name: "Market & Food Traditions",
    image: photos.tradition,
    gallery: [photos.tradition, photos.kinilaw, photos.delicacy],
    location: "Cantilan Public Market",
    distance: "0.8 km away",
    rating: "4.9",
    eyebrow: "LIVING LOCAL CULTURE",
    description: "Meet local vendors and discover fresh catch, kinilaw, sayongsong, and Cantilan’s food traditions.",
    about: "Cantilan Public Market offers an approachable way to experience living local culture. A morning visit reveals the town’s fresh seafood, produce, snacks, and conversations, while a guide can explain ingredients and preparation traditions.",
    bestTime: "6:00 AM – 10:00 AM",
    travelTime: "5 min from town center",
    activities: ["Guided market tour", "Local food tasting", "Vendor stories", "Cooking demonstration"],
    tips: "Bring small bills, ask permission before taking photos, and arrive early for the freshest selection.",
  },
  {
    id: "cantilan-river",
    category: "Rivers",
    name: "Cantilan River",
    image: photos.river,
    gallery: [photos.river, photos.trail, photos.boat],
    location: "Cantilan poblacion",
    distance: "1.6 km away",
    rating: "4.8",
    eyebrow: "RIVER LIFE IN CANTILAN",
    description: "A calm river corridor for paddling, waterside views, and a closer look at community life.",
    about: "Cantilan River winds through a landscape shaped by water and community. Visitors can enjoy a quiet riverside walk or arrange a guided paddle while learning about local fishing, plants, and seasonal river conditions.",
    bestTime: "6:00 AM – 4:00 PM",
    travelTime: "8–12 min by tricycle",
    activities: ["Guided river paddle", "Riverside walk", "Birdwatching", "Community eco-tour"],
    tips: "Use a life vest for water activities and check current and weather conditions with a local guide.",
  },
  {
    id: "cabahang-river-bend",
    category: "Rivers",
    name: "Cabahang River Bend",
    image: photos.trail,
    gallery: [photos.trail, photos.river, photos.mountain],
    location: "Rural Cantilan",
    distance: "7.3 km away",
    rating: "4.6",
    eyebrow: "QUIET RIVER COUNTRY",
    description: "A green rural river bend suited to nature walks, simple picnics, and guided wildlife spotting.",
    about: "Cabahang River Bend is a sample rural stop that highlights the quieter waterways beyond the poblacion. Its shaded banks offer a relaxed setting for observing plants and birdlife with a knowledgeable local companion.",
    bestTime: "6:30 AM – 3:30 PM",
    travelTime: "25 min by local transport",
    activities: ["Riverbank walk", "Picnic", "Wildlife spotting", "Nature sketching"],
    tips: "Stay clear of fast water after rain and respect nearby farms and private property.",
  },
];

function Icon({ name, size = 20, filled = false }: { name: IconName; size?: number; filled?: boolean }) {
  const common = {
    width: size,
    height: size,
    viewBox: "0 0 24 24",
    fill: filled ? "currentColor" : "none",
    stroke: "currentColor",
    strokeWidth: 1.9,
    strokeLinecap: "round" as const,
    strokeLinejoin: "round" as const,
    "aria-hidden": true,
  };
  const paths: Record<IconName, React.ReactNode> = {
    home: <><path d="m3 10 9-7 9 7" /><path d="M5 9v12h14V9M9 21v-7h6v7" /></>,
    compass: <><circle cx="12" cy="12" r="9" /><path d="m15.5 8.5-2 5-5 2 2-5 5-2Z" /></>,
    sparkles: <><path d="m12 3 1.2 3.8L17 8l-3.8 1.2L12 13l-1.2-3.8L7 8l3.8-1.2L12 3Z" /><path d="m19 14 .8 2.2L22 17l-2.2.8L19 20l-.8-2.2L16 17l2.2-.8L19 14ZM5 14l.6 1.6L7 16l-1.4.6L5 18l-.6-1.4L3 16l1.4-.4L5 14Z" /></>,
    calendar: <><rect x="3" y="5" width="18" height="16" rx="2" /><path d="M16 3v4M8 3v4M3 10h18" /></>,
    user: <><circle cx="12" cy="8" r="4" /><path d="M4 21a8 8 0 0 1 16 0" /></>,
    pin: <><path d="M20 10c0 5-8 11-8 11S4 15 4 10a8 8 0 1 1 16 0Z" /><circle cx="12" cy="10" r="2.5" /></>,
    search: <><circle cx="10.5" cy="10.5" r="6.5" /><path d="m16 16 5 5" /></>,
    arrow: <><path d="M20 12H4M10 18l-6-6 6-6" /></>,
    heart: <path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8l1.1 1.1L12 21l7.7-7.5 1.1-1.1a5.5 5.5 0 0 0 0-7.8Z" />,
    star: <path d="m12 2.8 2.8 5.7 6.2.9-4.5 4.4 1.1 6.2-5.6-2.9L6.4 20l1.1-6.2L3 9.4l6.2-.9L12 2.8Z" />,
    map: <><path d="m3 6 6-3 6 3 6-3v15l-6 3-6-3-6 3V6Z" /><path d="M9 3v15M15 6v15" /></>,
    filter: <><path d="M4 5h16M7 12h10M10 19h4" /></>,
    sliders: <><path d="M4 6h16M4 18h16M4 12h16" /><circle cx="8" cy="6" r="2" /><circle cx="16" cy="12" r="2" /><circle cx="10" cy="18" r="2" /></>,
    clock: <><circle cx="12" cy="12" r="9" /><path d="M12 7v5l3 2" /></>,
    users: <><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2" /><circle cx="9" cy="7" r="4" /><path d="M22 21v-2a4 4 0 0 0-3-3.9M16 3.1a4 4 0 0 1 0 7.8" /></>,
    language: <><circle cx="12" cy="12" r="9" /><path d="M3 12h18M12 3a15 15 0 0 1 0 18M12 3a15 15 0 0 0 0 18" /></>,
    shield: <><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z" /><path d="m9 12 2 2 4-4" /></>,
    check: <path d="m5 12 4 4L19 6" />,
    send: <><path d="m22 2-7 20-4-9-9-4 20-7Z" /><path d="M22 2 11 13" /></>,
    paperclip: <path d="m21.4 11.6-8.9 8.9a6 6 0 0 1-8.5-8.5l9.6-9.6a4 4 0 0 1 5.7 5.7l-9.7 9.6a2 2 0 0 1-2.8-2.8l8.9-8.9" />,
    image: <><rect x="3" y="4" width="18" height="16" rx="2" /><circle cx="9" cy="9" r="2" /><path d="m21 15-5-5L5 20" /></>,
    location: <><path d="M12 21s7-5.2 7-12A7 7 0 0 0 5 9c0 6.8 7 12 7 12Z" /><circle cx="12" cy="9" r="2" /></>,
    chevron: <path d="m9 18 6-6-6-6" />,
    bell: <><path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9ZM10 21h4" /></>,
    settings: <><circle cx="12" cy="12" r="3" /><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.9l.1.1-2.8 2.8-.1-.1a1.7 1.7 0 0 0-1.9-.3 1.7 1.7 0 0 0-1 1.6v.2h-4V21a1.7 1.7 0 0 0-1-1.6 1.7 1.7 0 0 0-1.9.3l-.1.1L4.2 17l.1-.1a1.7 1.7 0 0 0 .3-1.9A1.7 1.7 0 0 0 3 14H2.8v-4H3a1.7 1.7 0 0 0 1.6-1 1.7 1.7 0 0 0-.3-1.9L4.2 7 7 4.2l.1.1A1.7 1.7 0 0 0 9 4.6a1.7 1.7 0 0 0 1-1.6v-.2h4V3a1.7 1.7 0 0 0 1 1.6 1.7 1.7 0 0 0 1.9-.3l.1-.1L19.8 7l-.1.1a1.7 1.7 0 0 0-.3 1.9 1.7 1.7 0 0 0 1.6 1h.2v4H21a1.7 1.7 0 0 0-1.6 1Z" /></>,
    help: <><circle cx="12" cy="12" r="9" /><path d="M9.5 9a2.8 2.8 0 1 1 4.2 2.4c-1.2.7-1.7 1.1-1.7 2.6M12 18h.01" /></>,
    info: <><circle cx="12" cy="12" r="9" /><path d="M12 11v6M12 7h.01" /></>,
    logout: <><path d="M10 17l5-5-5-5M15 12H3M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4" /></>,
    eye: <><path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z" /><circle cx="12" cy="12" r="2.5" /></>,
    google: <><path d="M20 12.2c0-.7-.1-1.3-.2-1.9H12v3.6h4.5a3.8 3.8 0 0 1-1.7 2.5v2.3h2.9c1.7-1.6 2.3-3.8 2.3-6.5Z" /><path d="M12 20.3c2.4 0 4.4-.8 5.8-2.1l-2.9-2.3c-.8.5-1.8.9-2.9.9-2.3 0-4.3-1.6-5-3.7H4v2.4a8.8 8.8 0 0 0 8 4.8Z" /><path d="M7 13.1a5.4 5.4 0 0 1 0-3.4V7.3H4a8.8 8.8 0 0 0 0 8.2L7 13.1Z" /><path d="M12 6.2c1.3 0 2.5.5 3.4 1.3L18 5a8.7 8.7 0 0 0-14 2.3l3 2.4c.7-2 2.7-3.5 5-3.5Z" /></>,
    plus: <path d="M12 5v14M5 12h14" />,
    minus: <path d="M5 12h14" />,
    message: <path d="M21 15a4 4 0 0 1-4 4H8l-5 3V7a4 4 0 0 1 4-4h10a4 4 0 0 1 4 4v8Z" />,
  };
  return <svg {...common}>{paths[name]}</svg>;
}

function Logo({ light = false }: { light?: boolean }) {
  return (
    <div className={`logo ${light ? "logo-light" : ""}`}>
      <span className="logo-mark"><Icon name="location" size={25} /><span /></span>
      <strong>GuideGo</strong>
    </div>
  );
}

function Button({
  children,
  onClick,
  variant = "primary",
  className = "",
  disabled = false,
}: {
  children: React.ReactNode;
  onClick?: () => void;
  variant?: "primary" | "secondary" | "ghost" | "dark";
  className?: string;
  disabled?: boolean;
}) {
  return <button disabled={disabled} className={`btn btn-${variant} ${className}`} onClick={onClick}>{children}</button>;
}

function Header({ title, onBack, action }: { title: string; onBack?: () => void; action?: React.ReactNode }) {
  return (
    <div className="topbar">
      {onBack ? <button className="icon-btn" onClick={onBack} aria-label="Go back"><Icon name="arrow" /></button> : <span className="topbar-spacer" />}
      <h1>{title}</h1>
      {action || <span className="topbar-spacer" />}
    </div>
  );
}

function SearchBar({ placeholder = "Search destinations, places, or guides" }: { placeholder?: string }) {
  return (
    <label className="searchbar">
      <Icon name="search" size={19} />
      <input placeholder={placeholder} />
    </label>
  );
}

function Rating({ value = "4.9", reviews }: { value?: string; reviews?: number }) {
  return <span className="rating"><Icon name="star" size={14} filled /> {value}{reviews ? <span> ({reviews})</span> : null}</span>;
}

function Avatar({ initials, color = "avatar-coral", large = false }: { initials: string; color?: string; large?: boolean }) {
  return <div className={`avatar ${color} ${large ? "avatar-large" : ""}`}>{initials}</div>;
}

const navItems: { label: string; icon: IconName; screen: Screen }[] = [
  { label: "Home", icon: "home", screen: "home" },
  { label: "Explore", icon: "compass", screen: "explore" },
  { label: "AI Chat", icon: "sparkles", screen: "ai" },
  { label: "Bookings", icon: "calendar", screen: "bookings" },
  { label: "Profile", icon: "user", screen: "profile" },
];

function BottomNav({ current, go }: { current: Screen; go: (screen: Screen) => void }) {
  return (
    <nav className="bottom-nav">
      {navItems.map((item) => (
        <button key={item.label} className={current === item.screen ? "active" : ""} onClick={() => go(item.screen)}>
          <span><Icon name={item.icon} size={21} /></span>
          {item.label}
        </button>
      ))}
    </nav>
  );
}

function ScreenFrame({ children, nav, current, go, className = "" }: { children: React.ReactNode; nav?: boolean; current: Screen; go: (s: Screen) => void; className?: string }) {
  if (nav) {
    return (
      <main className={`screen screen-with-nav ${className}`}>
        <div className="screen-scroll">{children}</div>
        <BottomNav current={current} go={go} />
      </main>
    );
  }

  return <main className={`screen ${className}`}>{children}</main>;
}

function SplashScreen() {
  return (
    <main className="screen splash">
      <img src={photos.palawan} alt="Tropical coastline inspired by Cantilan, Surigao del Sur" />
      <div className="splash-overlay" />
      <div className="splash-route route-one" />
      <div className="splash-route route-two" />
      <div className="splash-content">
        <Logo light />
        <p>Discover Cantilan. Explore. Experience.</p>
      </div>
      <div className="splash-foot">YOUR JOURNEY STARTS HERE</div>
    </main>
  );
}

function AuthShell({ children }: { children: React.ReactNode }) {
  return (
    <main className="screen auth-screen">
      <div className="auth-art"><div className="sun-disc" /><div className="island island-one" /><div className="island island-two" /></div>
      <div className="auth-logo"><Logo /></div>
      {children}
    </main>
  );
}

function LoginScreen({ go }: { go: (s: Screen) => void }) {
  const [visible, setVisible] = useState(false);
  return (
    <AuthShell>
      <section className="auth-card">
        <div className="eyebrow">WELCOME TO YOUR NEXT ADVENTURE</div>
        <h1>Welcome Back!</h1>
        <p className="muted">Log in to discover the beauty of Cantilan.</p>
        <div className="form-stack">
          <label className="field"><span>Email address</span><input type="email" placeholder="traveler@email.com" /></label>
          <label className="field"><span>Password</span><div className="field-inner"><input type={visible ? "text" : "password"} placeholder="Enter your password" /><button onClick={() => setVisible(!visible)} aria-label="Show password"><Icon name="eye" /></button></div></label>
          <button className="text-link align-right">Forgot Password?</button>
          <Button onClick={() => go("home")}>Log In</Button>
          <div className="divider"><span>or continue with</span></div>
          <Button variant="secondary"><Icon name="google" size={19} /> Continue with Google</Button>
        </div>
        <p className="auth-switch">Don’t have an account? <button onClick={() => go("register")}>Register</button></p>
      </section>
    </AuthShell>
  );
}

function RegisterScreen({ go }: { go: (s: Screen) => void }) {
  const [agreed, setAgreed] = useState(true);
  return (
    <AuthShell>
      <section className="auth-card register-card">
        <div className="eyebrow">START EXPLORING</div>
        <h1>Create Your Account</h1>
        <p className="muted">Start discovering the hidden gems of Cantilan.</p>
        <div className="form-stack compact">
          <label className="field"><span>Full Name</span><input placeholder="Your full name" /></label>
          <label className="field"><span>Email address</span><input type="email" placeholder="traveler@email.com" /></label>
          <label className="field"><span>Password</span><input type="password" placeholder="Create a password" /></label>
          <label className="field"><span>Confirm Password</span><input type="password" placeholder="Repeat password" /></label>
          <label className="checkbox-row"><input type="checkbox" checked={agreed} onChange={(e) => setAgreed(e.target.checked)} /><span>I agree to the <b>Terms and Conditions</b></span></label>
          <Button onClick={() => go("home")} disabled={!agreed}>Create Account</Button>
        </div>
        <p className="auth-switch">Already have an account? <button onClick={() => go("login")}>Log In</button></p>
      </section>
    </AuthShell>
  );
}

function DestinationMiniCard({ image, name, location, distance, onClick }: { image: string; name: string; location: string; distance: string; onClick: () => void }) {
  return (
    <button className="destination-mini" onClick={onClick}>
      <div className="image-wrap"><img src={image} alt={name} /><span><Icon name="heart" size={16} /></span></div>
      <div className="destination-mini-content">
        <strong>{name}</strong>
        <p><Icon name="pin" size={13} /> {location}</p>
        <div><small>{distance}</small><Rating value="4.9" /></div>
      </div>
    </button>
  );
}

function HomeScreen({ go }: { go: (s: Screen) => void }) {
  return (
    <ScreenFrame current="home" go={go} nav className="home-screen">
      <header className="home-head">
        <div>
          <p>Your local travel companion</p>
          <h1>Explore Cantilan</h1>
          <button className="location-pill"><Icon name="pin" size={14} /> Cantilan, Surigao del Sur <span>⌄</span></button>
        </div>
        <div className="home-actions"><button className="notification-btn"><Icon name="bell" size={19} /><span /></button><button className="profile-avatar" onClick={() => go("profile")}>JT<span /></button></div>
      </header>
      <SearchBar placeholder="Search tourist spots, food, activities..." />
      <section className="content-section home-featured">
        <div className="section-title"><div><span>HANDPICKED LOCAL GEMS</span><h2>Featured in Cantilan</h2></div><button onClick={() => go("explore")}>See all</button></div>
        <div className="horizontal-list">
          <DestinationMiniCard image={photos.palawan} name="Ayoke Island" location="Cantilan, Surigao del Sur" distance="8.4 km away" onClick={() => go("destination")} />
          <DestinationMiniCard image={photos.beach} name="Baluarte Beach" location="Cantilan coastline" distance="3.2 km away" onClick={() => go("destination")} />
          <DestinationMiniCard image={photos.river} name="Cantilan River" location="Cantilan poblacion" distance="1.6 km away" onClick={() => go("destination")} />
        </div>
      </section>
      <section className="home-categories">
        <div className="section-title"><div><span>DISCOVER YOUR WAY</span><h2>Explore Categories</h2></div></div>
        <div className="category-grid">
          <button onClick={() => go("explore")}><Icon name="compass" /><span>Tourist Spots</span></button>
          <button onClick={() => go("food")}><Icon name="star" /><span>Local Food</span></button>
          <button onClick={() => go("activities")}><Icon name="users" /><span>Activities</span></button>
          <button onClick={() => go("guides")}><Icon name="user" /><span>Local Guides</span></button>
          <button onClick={() => go("map")}><Icon name="map" /><span>Map</span></button>
        </div>
      </section>
      <section className="ai-banner">
        <div className="ai-orbit"><Icon name="sparkles" size={27} /></div>
        <div>
          <span>CANTILAN TRAVEL CONCIERGE</span>
          <h2>Not sure where<br />to go?</h2>
          <p>Find the best places and activities around town.</p>
          <Button variant="dark" onClick={() => go("ai")}>Ask GuideGo AI <Icon name="chevron" size={17} /></Button>
        </div>
        <div className="banner-lines" />
      </section>
      <section className="content-section recommended">
        <div className="section-title"><div><span>CURATED FOR YOU</span><h2>Recommended For You</h2></div><button onClick={() => go("explore")}>See all</button></div>
        <button className="feature-card" onClick={() => go("destination")}>
          <img src={photos.lagoon} alt="Tropical island scenery near Cantilan" />
          <div className="feature-gradient" />
          <span className="heart-btn"><Icon name="heart" size={18} /></span>
          <div className="feature-copy">
            <span>TOP PICK · NATURE</span>
            <h3>Ayoke Island</h3>
            <p>A peaceful island escape with clear water, coconut palms, and quiet beaches.</p>
            <div><span><Icon name="pin" size={14} /> Cantilan, Surigao del Sur</span><Rating value="4.9" /></div>
          </div>
        </button>
      </section>
    </ScreenFrame>
  );
}

const categories = ["All Spots", "Beaches", "Islands", "Nature", "Cultural", "Rivers"] as const;

function ExploreScreen({ go, openDestination, category, setCategory }: { go: (s: Screen) => void; openDestination: (destination: TouristDestination) => void; category: DestinationFilter; setCategory: (category: DestinationFilter) => void }) {
  const [mapMode, setMapMode] = useState(false);
  const filteredDestinations = category === "All Spots"
    ? touristDestinations
    : touristDestinations.filter((destination) => destination.category === category);
  const featuredDestination = filteredDestinations[0];
  return (
    <ScreenFrame current="explore" go={go} nav>
      <div className="page-pad explore-head">
        <p className="eyebrow">DISCOVER THE MUNICIPALITY</p>
        <h1>Tourist Spots in Cantilan</h1>
        <div className="search-row"><SearchBar placeholder="Where do you want to go?" /><button className="square-btn"><Icon name="filter" /></button></div>
        <div className="toggle-row">
          <div className="segmented">
            <button className={!mapMode ? "active" : ""} onClick={() => setMapMode(false)}>List</button>
            <button className={mapMode ? "active" : ""} onClick={() => setMapMode(true)}><Icon name="map" size={16} /> Map</button>
          </div>
          <button className="sort-link"><Icon name="sliders" size={16} /> Sort</button>
        </div>
      </div>
      <div className="chips">{categories.map((item) => <button key={item} className={category === item ? "active" : ""} onClick={() => setCategory(item)}>{item}</button>)}</div>
      {mapMode ? (
        <section className="map-view">
          <div className="map-road r1" /><div className="map-road r2" /><div className="map-water" />
          {filteredDestinations.slice(0, 4).map((destination, index) => {
            const positions = [["32%", "28%"], ["64%", "36%"], ["44%", "62%"], ["72%", "68%"]];
            return <button key={destination.id} style={{ left: positions[index][0], top: positions[index][1] }} onClick={() => openDestination(destination)} aria-label={`View ${destination.name}`}><Icon name="pin" filled /></button>;
          })}
          <button className="map-card" onClick={() => openDestination(featuredDestination)}>
            <img src={featuredDestination.image} alt={featuredDestination.name} />
            <div><strong>{featuredDestination.name}</strong><p>{featuredDestination.distance} · <Rating value={featuredDestination.rating} /></p></div>
          </button>
        </section>
      ) : (
        <section className="explore-list page-pad">
          <div className="category-summary">
            <span>{category === "All Spots" ? "EXPLORE ALL OF CANTILAN" : `${category.toUpperCase()} IN CANTILAN`}</span>
            <strong>{filteredDestinations.length} places to discover</strong>
            <p>Tap any destination to see photos, visitor information, and available activities.</p>
          </div>
          {filteredDestinations.map((destination) => (
            <ExploreCard
              key={destination.id}
              image={destination.image}
              name={destination.name}
              location={destination.location}
              distance={destination.distance}
              description={destination.description}
              rating={destination.rating}
              activities={destination.activities}
              go={go}
              onClick={() => openDestination(destination)}
            />
          ))}
        </section>
      )}
    </ScreenFrame>
  );
}

function ExploreCard({ image, name, location, distance, description, rating = "4.9", activities = [], go, onClick }: { image: string; name: string; location: string; distance: string; description: string; rating?: string; activities?: string[]; go: (s: Screen) => void; onClick?: () => void }) {
  const [liked, setLiked] = useState(false);
  return (
    <article className="explore-card">
      <button className={`floating-heart ${liked ? "liked" : ""}`} onClick={() => setLiked(!liked)}><Icon name="heart" filled={liked} size={18} /></button>
      <button className="card-hit" onClick={onClick || (() => go("destination"))} aria-label={`Open ${name}`} />
      <img src={image} alt={name} />
      <div className="explore-copy">
        <div className="title-rating"><h2>{name}</h2><Rating value={rating} /></div>
        <p className="place-line"><Icon name="pin" size={14} /> {location} <span>· {distance}</span></p>
        <p>{description}</p>
        {activities.length > 0 && <div className="card-activities">{activities.slice(0, 3).map((activity) => <span key={activity}>{activity}</span>)}</div>}
      </div>
    </article>
  );
}

function DestinationScreen({ go, destination }: { go: (s: Screen) => void; destination: TouristDestination }) {
  const [liked, setLiked] = useState(false);
  return (
    <ScreenFrame current="destination" go={go} className="details-screen">
      <section className="details-hero">
        <img src={destination.image} alt={`${destination.name} in ${destination.location}`} />
        <div className="hero-shade" />
        <button className="glass-btn back" onClick={() => go("explore")}><Icon name="arrow" /></button>
        <button className={`glass-btn favorite ${liked ? "liked" : ""}`} onClick={() => setLiked(!liked)}><Icon name="heart" filled={liked} /></button>
        <button className="glass-btn share"><Icon name="send" size={18} /></button>
        <div className="hero-count"><Icon name="image" size={15} /> 1 / {destination.gallery.length}</div>
      </section>
      <div className="details-content">
        <div className="detail-heading"><div><span className="eyebrow">{destination.eyebrow}</span><h1>{destination.name}</h1><p><Icon name="pin" size={15} /> {destination.location}</p></div><div className="rating-box"><strong>{destination.rating}</strong><span><Icon name="star" size={13} filled /> visitor rating</span></div></div>
        <div className="quick-facts">
          <div><Icon name="clock" /><span><b>Best visiting time</b><small>{destination.bestTime}</small></span></div>
          <div><Icon name="map" /><span><b>{destination.travelTime}</b><small>{destination.distance}</small></span></div>
        </div>
        <section className="detail-section"><h2>About This Place</h2><p>{destination.about}</p><div className="visitor-tip"><Icon name="info" size={17} /><span><b>Local visitor tip</b>{destination.tips}</span></div></section>
        <section className="detail-section">
          <div className="section-inline"><div><span className="eyebrow">PHOTO HIGHLIGHTS</span><h2>See {destination.name}</h2></div></div>
          <div className="destination-gallery">{destination.gallery.map((image, index) => <img key={image} src={image} alt={`${destination.name} view ${index + 1}`} />)}</div>
        </section>
        <section className="detail-section">
          <div className="section-inline"><div><span className="eyebrow">FLAVORS OF CANTILAN</span><h2>What to Eat</h2></div><button onClick={() => go("food")}>See all</button></div>
          <div className="local-card-row">
            <button className="local-info-card" onClick={() => go("foodDetail")}><img src={photos.kinilaw} alt="Fresh fish kinilaw" /><div><strong>Surigao-style Kinilaw</strong><p>Fresh catch cured in vinegar, ginger, and chili.</p><span>Cantilan public market · ₱120–₱220</span></div></button>
            <button className="local-info-card" onClick={() => go("foodDetail")}><img src={photos.fish} alt="Grilled fresh fish" /><div><strong>Inihaw na Isda</strong><p>Market-fresh fish grilled over charcoal.</p><span>Coastal eateries · ₱180–₱350</span></div></button>
          </div>
        </section>
        <section className="detail-section">
          <div className="section-inline"><div><span className="eyebrow">MAKE A DAY OF IT</span><h2>Things to Do</h2></div><button onClick={() => go("activities")}>See all</button></div>
          <div className="activity-detail-grid">
            {destination.activities.map((activity, index) => <button key={activity} onClick={() => go("activityDetail")}><Icon name={index % 3 === 0 ? "compass" : index % 3 === 1 ? "image" : "users"} /><strong>{activity}</strong><small>Locally recommended</small></button>)}
          </div>
        </section>
        <section className="detail-section"><div className="section-inline"><div><span className="eyebrow">PLAN YOUR ROUTE</span><h2>How to Get There</h2></div><button onClick={() => go("map")}>Open map</button></div><div className="location-map"><div className="map-road r1" /><div className="map-road r2" /><span><Icon name="pin" filled /></span><i className="user-map-dot" /></div><div className="direction-meta"><span><Icon name="map" size={16} /> {destination.distance} · {destination.travelTime}</span><Button onClick={() => go("map")}>Get Directions</Button></div></section>
        <section className="detail-section guides-preview">
          <div className="section-inline"><div><span className="eyebrow">EXPLORE LIKE A LOCAL</span><h2>Available Local Guides</h2></div><button onClick={() => go("guides")}>See all</button></div>
          {guides.slice(0, 2).map((guide) => <GuideCompact key={guide.name} guide={guide} onClick={() => go("guide")} />)}
        </section>
      </div>
      <div className="sticky-action"><Button onClick={() => go("guides")}>Find a Guide for This Destination <Icon name="chevron" size={18} /></Button></div>
    </ScreenFrame>
  );
}

function GuideCompact({ guide, onClick }: { guide: typeof guides[number]; onClick: () => void }) {
  return (
    <article className="guide-compact">
      <Avatar initials={guide.initials} color={guide.color} />
      <div><div className="verified-name"><strong>{guide.name}</strong><Icon name="shield" size={15} /></div><p><Rating value={guide.rating} /> · {guide.tours} tours</p><small>{guide.languages}</small></div>
      <Button variant="secondary" onClick={onClick}>View</Button>
    </article>
  );
}

function AiScreen({ go }: { go: (s: Screen) => void }) {
  const [messages, setMessages] = useState([
    { ai: true, text: "Hi! I’m GuideGo AI. I can help you discover the best places, food, activities, and local guides in Cantilan." },
    { ai: false, text: "I’d love a quiet island near Cantilan with a local guide." },
    { ai: true, text: "Ayoke Island is a great match. It’s about 8.4 km from town, rated 4.9, and ideal for swimming and coastal photography. Mara Dela Cruz is available from ₱1,800." },
  ]);
  const [message, setMessage] = useState("");
  const send = (text = message) => {
    if (!text.trim()) return;
    setMessages([...messages, { ai: false, text }]);
    setMessage("");
  };
  return (
    <ScreenFrame current="ai" go={go} className="chat-screen">
      <div className="chat-header">
        <button className="icon-btn" onClick={() => go("home")}><Icon name="arrow" /></button>
        <div className="ai-avatar"><Icon name="sparkles" /></div>
        <div><h1>GuideGo AI</h1><p><span /> Online</p></div>
        <button className="icon-btn"><Icon name="info" /></button>
      </div>
      <div className="chat-body">
        <div className="chat-date">TODAY</div>
        <div className="messages">
          {messages.map((item, index) => <div key={index} className={`message ${item.ai ? "ai" : "user"}`}>{item.ai && <span className="mini-ai"><Icon name="sparkles" size={14} /></span>}<p>{item.text}</p></div>)}
        </div>
        <div className="recommendation-snippet" onClick={() => go("destination")}>
          <img src={photos.palawan} alt="Ayoke Island" /><div><span>RECOMMENDED IN CANTILAN</span><strong>Ayoke Island</strong><p><Icon name="pin" size={12} /> 8.4 km · <Rating value="4.9" /></p><Button onClick={() => go("destination")}>View Destination</Button></div><Icon name="chevron" />
        </div>
        <p className="suggestion-title">TRY ASKING</p>
        <div className="suggestions">{["What tourist spots should I visit?", "What can I do in Cantilan?", "What local food should I try?", "Recommend a place near me.", "Find me a local guide.", "Plan a day trip in Cantilan."].map((text) => <button key={text} onClick={() => send(text)}>{text}</button>)}</div>
      </div>
      <div className="chat-composer"><button><Icon name="paperclip" /></button><input value={message} onChange={(e) => setMessage(e.target.value)} onKeyDown={(e) => e.key === "Enter" && send()} placeholder="Ask me anything..." /><button className="send-btn" onClick={() => send()}><Icon name="send" size={18} /></button></div>
    </ScreenFrame>
  );
}

function GuideListScreen({ go }: { go: (s: Screen) => void }) {
  return (
    <ScreenFrame current="guides" go={go}>
      <Header title="Local Guides in Cantilan" onBack={() => go("destination")} />
      <div className="page-pad guide-list-head">
        <p className="muted">Meet verified Cantilan locals who know the coast, communities, food, and safest routes.</p>
        <div className="search-row"><SearchBar placeholder="Search by name or specialty" /><button className="square-btn"><Icon name="filter" /></button></div>
        <div className="results-row"><span><b>24</b> guides available</span><button><Icon name="sliders" size={16} /> Top rated</button></div>
      </div>
      <section className="guide-list page-pad">
        {guides.map((guide, index) => (
          <article className="guide-card" key={guide.name}>
            <div className="guide-card-top">
              <Avatar initials={guide.initials} color={guide.color} large />
              <div className="guide-main"><div className="verified-name"><h2>{guide.name}</h2><Icon name="shield" size={17} /></div><p><Rating value={guide.rating} reviews={guide.reviews} /></p><small><Icon name="pin" size={13} /> Cantilan, Surigao del Sur · {index + 3} yrs experience</small></div>
              <button className="heart-icon"><Icon name="heart" size={18} /></button>
            </div>
            <div className="guide-tags"><span><Icon name="language" size={14} /> {guide.languages}</span><span>{guide.specialty}</span></div>
            <div className="guide-card-foot"><div><small>STARTING FROM</small><strong>{guide.price}<em>/tour</em></strong></div><Button onClick={() => go("guide")}>View Profile</Button></div>
          </article>
        ))}
      </section>
    </ScreenFrame>
  );
}

function GuideProfileScreen({ go }: { go: (s: Screen) => void }) {
  return (
    <ScreenFrame current="guide" go={go} className="guide-profile">
      <div className="profile-cover">
        <div className="profile-pattern" />
        <button className="glass-btn back" onClick={() => go("guides")}><Icon name="arrow" /></button>
        <button className="glass-btn favorite"><Icon name="heart" /></button>
      </div>
      <div className="profile-content">
        <div className="profile-avatar-large"><Avatar initials="MD" color="avatar-coral" large /><span><Icon name="check" size={13} /></span></div>
        <div className="profile-title"><div className="verified-name"><h1>Mara Dela Cruz</h1><Icon name="shield" size={18} /></div><p><Icon name="pin" size={14} /> Cantilan, Surigao del Sur</p></div>
        <div className="profile-stats"><div><strong>4.9</strong><span>128 reviews</span></div><div><strong>6+</strong><span>Years experience</span></div><div><strong>86</strong><span>Tours hosted</span></div></div>
        <section className="detail-section"><h2>About Mara</h2><p>Madayaw! I’m Mara, a Cantilan local and community eco-guide. I grew up exploring our coastline and love introducing visitors to Ayoke Island, local seafood traditions, and the quieter nature spots around town.</p></section>
        <section className="detail-section"><h2>Languages & specialties</h2><div className="profile-pills"><span>English</span><span>Filipino</span><span>Surigaonon</span><span>Ayoke Island</span><span>Coastal culture</span></div></section>
        <section className="detail-section tours">
          <div className="section-inline"><h2>Available Tours</h2><button>See all</button></div>
          <article className="tour-card"><img src={photos.boat} alt="Ayoke Island boat tour" /><div><span>FULL DAY · 7 HOURS</span><h3>Ayoke Island Coastal Escape</h3><p><Rating value="4.9" /> · Up to 6 guests</p><strong>₱1,800 <small>/ group</small></strong></div></article>
          <article className="tour-card"><img src={photos.river} alt="Cantilan river and nature experience" /><div><span>HALF DAY · 4 HOURS</span><h3>Cantilan River & Food Story</h3><p><Rating value="4.8" /> · Up to 5 guests</p><strong>₱1,400 <small>/ group</small></strong></div></article>
        </section>
        <section className="detail-section reviews">
          <div className="section-inline"><h2>Traveler Reviews</h2><button>View all</button></div>
          <article><div className="review-head"><Avatar initials="KL" color="avatar-blue" /><div><strong>Kate L.</strong><Rating value="5.0" /></div><small>2 weeks ago</small></div><p>“Mara made Cantilan feel like home. She handled our boat arrangements, shared local stories, and knew the perfect quiet swimming spot.”</p></article>
        </section>
        <Button variant="secondary" className="profile-chat-button" onClick={() => go("guideChat")}><Icon name="message" size={18} /> Chat with Guide</Button>
      </div>
      <div className="sticky-action profile-action"><div><small>STARTING FROM</small><strong>₱1,800 <em>/ tour</em></strong></div><Button onClick={() => go("booking")}>Book This Guide</Button></div>
    </ScreenFrame>
  );
}

function BookingScreen({ go }: { go: (s: Screen) => void }) {
  const [guests, setGuests] = useState(2);
  const [date, setDate] = useState("Jun 18");
  const [time, setTime] = useState("8:00 AM");
  return (
    <ScreenFrame current="booking" go={go}>
      <Header title="Book Your Local Guide" onBack={() => go("guide")} />
      <div className="booking-body page-pad">
        <div className="booking-progress"><span className="active" /><span /><span /></div>
        <section className="booking-summary"><Avatar initials="MD" color="avatar-coral" /><div><span>YOUR CANTILAN GUIDE</span><strong>Mara Dela Cruz <Icon name="shield" size={14} /></strong><Rating value="4.9" reviews={128} /></div></section>
        <section className="selected-tour"><img src={photos.boat} alt="Ayoke Island coastal boat tour" /><div><span>SELECTED EXPERIENCE</span><h2>Ayoke Island Coastal Escape</h2><p><Icon name="pin" size={13} /> Ayoke Island, Cantilan</p></div></section>
        <section className="booking-section"><h2>Choose a date</h2><div className="date-row">{["Jun 17", "Jun 18", "Jun 19", "Jun 20"].map((item) => <button key={item} className={date === item ? "active" : ""} onClick={() => setDate(item)}><span>{item.split(" ")[0]}</span><strong>{item.split(" ")[1]}</strong><small>{item === "Jun 18" ? "WED" : item === "Jun 19" ? "THU" : item === "Jun 20" ? "FRI" : "TUE"}</small></button>)}</div></section>
        <section className="booking-section"><h2>Select a time</h2><div className="time-row">{["8:00 AM", "9:30 AM", "1:00 PM"].map((item) => <button key={item} className={time === item ? "active" : ""} onClick={() => setTime(item)}>{item}</button>)}</div></section>
        <section className="booking-section guests-row"><div><h2>Number of guests</h2><p>Maximum of 6 guests</p></div><div className="stepper"><button onClick={() => setGuests(Math.max(1, guests - 1))}><Icon name="minus" size={17} /></button><strong>{guests}</strong><button onClick={() => setGuests(Math.min(6, guests + 1))}><Icon name="plus" size={17} /></button></div></section>
        <section className="booking-section"><h2>Special requests <span>(optional)</span></h2><textarea placeholder="Dietary needs, accessibility requests, or anything Maya should know..." /></section>
        <section className="price-card"><h2>Price summary</h2><div><span>Tour price</span><b>₱1,800</b></div><div><span>Service fee</span><b>₱180</b></div><hr /><div className="total"><span>Total</span><strong>₱1,980</strong></div><p>No payment is charged in this prototype.</p></section>
      </div>
      <div className="sticky-action"><Button onClick={() => go("confirmed")}>Confirm Booking · ₱1,980</Button></div>
    </ScreenFrame>
  );
}

function ConfirmationScreen({ go }: { go: (s: Screen) => void }) {
  return (
    <ScreenFrame current="confirmed" go={go} className="confirmation-screen">
      <div className="confetti c1" /><div className="confetti c2" /><div className="confetti c3" /><div className="confetti c4" />
      <div className="success-mark"><span><Icon name="check" size={39} /></span></div>
      <span className="eyebrow">YOU’RE ALL SET</span>
      <h1>Booking Confirmed!</h1>
      <p>Your Cantilan adventure with Mara is officially on the calendar.</p>
      <section className="ticket">
        <div className="ticket-image"><img src={photos.boat} alt="Ayoke Island" /><div><span>AYOKE ISLAND, CANTILAN</span><h2>Coastal Escape</h2></div></div>
        <div className="ticket-guide"><Avatar initials="MD" color="avatar-coral" /><div><small>YOUR GUIDE</small><strong>Mara Dela Cruz <Icon name="shield" size={14} /></strong></div><Rating value="4.9" /></div>
        <div className="ticket-dash" />
        <div className="ticket-info"><div><small>DATE</small><strong>Jun 18, 2026</strong></div><div><small>TIME</small><strong>8:00 AM</strong></div><div><small>GUESTS</small><strong>2 travelers</strong></div><div><small>REFERENCE</small><strong>GG-260618-42</strong></div></div>
      </section>
      <div className="confirmation-actions"><Button onClick={() => go("bookings")}>View Booking</Button><Button variant="secondary" onClick={() => go("guideChat")}><Icon name="message" size={18} /> Chat with Guide</Button><button className="text-link" onClick={() => go("home")}>Back to Home</button></div>
    </ScreenFrame>
  );
}

function GuideChatScreen({ go }: { go: (s: Screen) => void }) {
  const [messages, setMessages] = useState([
    { mine: false, text: "Hi Jamie! I’m excited to show you Ayoke Island. I’ve confirmed your booking for June 18." },
    { mine: true, text: "Hi Mara! We’re excited too. Is there anything we should bring?" },
    { mine: false, text: "Bring sunscreen, a reusable water bottle, and sandals. I’ll take care of the rest, including snorkeling gear." },
  ]);
  const [message, setMessage] = useState("");
  const send = () => {
    if (!message.trim()) return;
    setMessages([...messages, { mine: true, text: message }]);
    setMessage("");
  };
  return (
    <ScreenFrame current="guideChat" go={go} className="chat-screen guide-chat">
      <div className="chat-header">
        <button className="icon-btn" onClick={() => go("confirmed")}><Icon name="arrow" /></button>
        <Avatar initials="MD" color="avatar-coral" />
        <div><h1>Mara Dela Cruz</h1><p><span /> Online</p></div>
        <button className="icon-btn"><Icon name="info" /></button>
      </div>
      <div className="chat-body">
        <div className="booking-chat-note"><Icon name="calendar" /><div><span>UPCOMING TOUR</span><strong>Ayoke Island · Jun 18, 8:00 AM</strong></div><Icon name="chevron" /></div>
        <div className="chat-date">TODAY</div>
        <div className="messages">{messages.map((item, index) => <div key={index} className={`message ${item.mine ? "user" : "ai"}`}><p>{item.text}</p></div>)}</div>
      </div>
      <div className="chat-composer"><button><Icon name="paperclip" /></button><button><Icon name="location" /></button><input value={message} onChange={(e) => setMessage(e.target.value)} onKeyDown={(e) => e.key === "Enter" && send()} placeholder="Type a message..." /><button className="send-btn" onClick={send}><Icon name="send" size={18} /></button></div>
    </ScreenFrame>
  );
}

function BookingsScreen({ go }: { go: (s: Screen) => void }) {
  const [tab, setTab] = useState("Upcoming");
  return (
    <ScreenFrame current="bookings" go={go} nav>
      <div className="page-pad bookings-head"><p className="eyebrow">YOUR ADVENTURES</p><h1>My Bookings</h1></div>
      <div className="tabs">{["Upcoming", "Completed", "Cancelled"].map((item) => <button className={tab === item ? "active" : ""} onClick={() => setTab(item)} key={item}>{item}</button>)}</div>
      <div className="page-pad bookings-list">
        {tab === "Upcoming" ? (
          <>
            <article className="booking-card">
              <div className="booking-card-img"><img src={photos.boat} alt="Ayoke Island" /><span>CONFIRMED</span></div>
              <div className="booking-card-copy"><p className="eyebrow">JUNE 18, 2026 · 8:00 AM</p><h2>Ayoke Island Coastal Escape</h2><p><Icon name="pin" size={14} /> Cantilan, Surigao del Sur</p><div className="booking-guide-mini"><Avatar initials="MD" color="avatar-coral" /><span>with <b>Mara Dela Cruz</b></span><strong>₱1,980</strong></div><Button variant="secondary" onClick={() => go("confirmed")}>View Details</Button></div>
            </article>
            <div className="travel-tip"><Icon name="sparkles" /><div><strong>A little travel tip</strong><p>Message Mara before your tour to confirm tide conditions and the Cantilan boat meetup point.</p></div></div>
          </>
        ) : tab === "Completed" ? (
          <article className="booking-card compact-booking"><div className="booking-card-img"><img src={photos.river} alt="Cantilan River" /><span className="neutral">COMPLETED</span></div><div className="booking-card-copy"><p className="eyebrow">MARCH 04, 2026</p><h2>Cantilan River & Food Story</h2><p>with Jun Abad · ₱1,650</p><Button variant="secondary">Leave a Review</Button></div></article>
        ) : <div className="empty-state"><div><Icon name="calendar" size={29} /></div><h2>No cancelled bookings</h2><p>Your travel plans are looking good.</p></div>}
      </div>
    </ScreenFrame>
  );
}

const localFoods = [
  { name: "Surigao-style Kinilaw", image: photos.kinilaw, place: "Cantilan Public Market", price: "₱120–₱220", rating: "4.8", description: "Fresh local fish cured in vinegar with ginger, onion, chili, and calamansi." },
  { name: "Inihaw na Isda", image: photos.fish, place: "Coastal eateries", price: "₱180–₱350", rating: "4.7", description: "The day’s fresh catch grilled over charcoal and served with a bright local dipping sauce." },
  { name: "Sayongsong", image: photos.delicacy, place: "Poblacion bakeries & stalls", price: "₱20–₱50", rating: "4.8", description: "A soft Surigaonon rice delicacy made with coconut milk and wrapped in banana leaf." },
];

function CatalogHeader({ eyebrow, title, back, children }: { eyebrow: string; title: string; back: () => void; children?: React.ReactNode }) {
  return <><Header title="" onBack={back} /><div className="page-pad catalog-title"><p className="eyebrow">{eyebrow}</p><h1>{title}</h1>{children}</div></>;
}

function FoodScreen({ go }: { go: (s: Screen) => void }) {
  const [category, setCategory] = useState("Local Dishes");
  return (
    <ScreenFrame current="food" go={go} nav>
      <CatalogHeader eyebrow="TASTE THE TOWN" title="Local Food in Cantilan" back={() => go("home")}>
        <p>Discover coastal flavors and Surigaonon delicacies prepared by local cooks.</p>
        <SearchBar placeholder="Search dishes or places..." />
      </CatalogHeader>
      <div className="chips food-chips">{["Local Dishes", "Seafood", "Snacks", "Delicacies", "Drinks"].map((item) => <button className={category === item ? "active" : ""} onClick={() => setCategory(item)} key={item}>{item}</button>)}</div>
      <section className="page-pad catalog-list">
        {localFoods.map((food) => <button className="catalog-card" key={food.name} onClick={() => go("foodDetail")}><img src={food.image} alt={food.name} /><span className="floating-rating"><Rating value={food.rating} /></span><div><h2>{food.name}</h2><p>{food.description}</p><div className="catalog-meta"><span><Icon name="pin" size={13} /> {food.place}</span><strong>{food.price}</strong></div></div></button>)}
      </section>
    </ScreenFrame>
  );
}

function FoodDetailScreen({ go }: { go: (s: Screen) => void }) {
  return (
    <ScreenFrame current="foodDetail" go={go} className="simple-detail">
      <section className="details-hero compact-hero"><img src={photos.kinilaw} alt="A fresh seafood dish representing Surigao-style kinilaw" /><div className="hero-shade" /><button className="glass-btn back" onClick={() => go("food")}><Icon name="arrow" /></button><button className="glass-btn favorite"><Icon name="heart" /></button></section>
      <div className="details-content">
        <span className="eyebrow">CANTILAN COASTAL FAVORITE</span><div className="detail-heading"><div><h1>Surigao-style Kinilaw</h1><p><Icon name="pin" size={15} /> Cantilan Public Market</p></div><div className="rating-box"><strong>4.8</strong><span><Icon name="star" size={13} filled /> 42 reviews</span></div></div>
        <section className="detail-section"><h2>About the Dish</h2><p>Kinilaw celebrates the freshness of the Cantilan coast. Local fish is cut into bite-sized pieces and briefly cured in native vinegar, then balanced with ginger, onion, calamansi, and chili. Ask the vendor which catch arrived that morning for the best experience.</p></section>
        <div className="food-facts"><div><span>PRICE RANGE</span><strong>₱120–₱220</strong></div><div><span>BEST TIME</span><strong>Lunch or merienda</strong></div></div>
        <section className="detail-section"><h2>Where to Try It</h2><div className="place-recommendation"><Icon name="pin" /><div><strong>Cantilan Public Market food stalls</strong><p>Poblacion, Cantilan · approximately 0.8 km away</p></div></div><Button onClick={() => go("map")}>Show on Map</Button></section>
      </div>
    </ScreenFrame>
  );
}

const cantilanActivities = [
  { name: "Ayoke Island Coastal Day", image: photos.palawan, location: "Ayoke Island", duration: "5–7 hours", level: "Easy", description: "Boat across from Cantilan for swimming, beach time, and a locally guided island walk." },
  { name: "Cantilan River Nature Paddle", image: photos.river, location: "Cantilan River", duration: "2 hours", level: "Beginner", description: "Enjoy a calm guided paddle with views of riverside vegetation and community life." },
  { name: "Baluarte Sunrise Walk", image: photos.beach, location: "Baluarte Beach", duration: "1–2 hours", level: "Easy", description: "Start early for soft coastal light, a quiet beach walk, and local breakfast nearby." },
];

function ActivitiesScreen({ go }: { go: (s: Screen) => void }) {
  const [category, setCategory] = useState("Nature");
  return (
    <ScreenFrame current="activities" go={go} nav>
      <CatalogHeader eyebrow="MAKE MEMORIES LOCALLY" title="Things to Do in Cantilan" back={() => go("home")}><p>From island mornings to cultural food walks, experience Cantilan at a local pace.</p></CatalogHeader>
      <div className="chips">{["Nature", "Beach", "Adventure", "Culture", "Food", "Sightseeing"].map((item) => <button className={category === item ? "active" : ""} onClick={() => setCategory(item)} key={item}>{item}</button>)}</div>
      <section className="page-pad catalog-list">
        {cantilanActivities.map((activity) => <button className="activity-card" key={activity.name} onClick={() => go("activityDetail")}><img src={activity.image} alt={activity.name} /><div><span className="eyebrow">{activity.location}</span><h2>{activity.name}</h2><p>{activity.description}</p><div><span><Icon name="clock" size={14} /> {activity.duration}</span><span><Icon name="compass" size={14} /> {activity.level}</span></div><small>Recommended spot: {activity.location}</small></div></button>)}
      </section>
    </ScreenFrame>
  );
}

function ActivityDetailScreen({ go }: { go: (s: Screen) => void }) {
  return (
    <ScreenFrame current="activityDetail" go={go} className="simple-detail">
      <section className="details-hero compact-hero"><img src={photos.palawan} alt="Ayoke Island coastal scenery" /><div className="hero-shade" /><button className="glass-btn back" onClick={() => go("activities")}><Icon name="arrow" /></button><button className="glass-btn favorite"><Icon name="heart" /></button></section>
      <div className="details-content">
        <span className="eyebrow">NATURE · BEACH · LOCAL CULTURE</span><h1 className="standalone-title">Ayoke Island Coastal Day</h1><p className="detail-location"><Icon name="pin" size={15} /> Ayoke Island, Cantilan</p>
        <div className="quick-facts"><div><Icon name="clock" /><span><b>5–7 hours</b><small>Recommended duration</small></span></div><div><Icon name="compass" /><span><b>Easy</b><small>Family-friendly</small></span></div></div>
        <section className="detail-section"><h2>What You’ll Experience</h2><p>Meet your local boat operator in Cantilan, cross to Ayoke Island, and spend the day swimming, walking the shoreline, taking photos, and enjoying a simple packed lunch. A local guide helps coordinate tides and community access.</p></section>
        <section className="detail-section"><h2>What to Bring</h2><div className="profile-pills"><span>Drinking water</span><span>Sun protection</span><span>Dry bag</span><span>Reef-safe sandals</span></div></section>
        <section className="detail-section"><h2>Recommended for This Activity</h2><GuideCompact guide={guides[0]} onClick={() => go("guide")} /></section>
      </div>
      <div className="sticky-action"><Button onClick={() => go("guides")}>Find a Local Guide</Button></div>
    </ScreenFrame>
  );
}

function MapScreen({ go }: { go: (s: Screen) => void }) {
  const [selected, setSelected] = useState(true);
  return (
    <ScreenFrame current="map" go={go} nav className="full-map-screen">
      <div className="map-top"><button className="icon-btn" onClick={() => go("home")}><Icon name="arrow" /></button><div><p className="eyebrow">CANTILAN, SURIGAO DEL SUR</p><h1>Explore Cantilan</h1></div></div>
      <div className="map-controls"><SearchBar placeholder="Search around Cantilan..." /><button className="square-btn"><Icon name="filter" /></button></div>
      <div className="cantilan-map">
        <div className="map-water cantilan-water" /><div className="map-road r1" /><div className="map-road r2" /><span className="map-place-label town">CANTILAN TOWN</span><span className="map-place-label sea">PHILIPPINE SEA</span>
        <button className="map-marker spot m1" onClick={() => setSelected(true)}><Icon name="pin" filled /></button>
        <button className="map-marker food m2"><Icon name="star" filled /></button>
        <button className="map-marker activity m3"><Icon name="compass" /></button>
        <button className="map-marker guide m4"><Icon name="user" /></button>
        <button className="current-location"><Icon name="location" /></button>
        <div className="map-legend"><span><i className="spot" />Spots</span><span><i className="food" />Food</span><span><i className="activity" />Activities</span><span><i className="guide" />Guides</span></div>
        {selected && <article className="map-destination-card"><img src={photos.palawan} alt="Ayoke Island" /><div><span>ISLAND · 8.4 KM</span><h2>Ayoke Island</h2><Rating value="4.9" /><Button onClick={() => go("destination")}>View Details</Button></div><button className="map-close" onClick={() => setSelected(false)}>×</button></article>}
      </div>
    </ScreenFrame>
  );
}

function FavoritesScreen({ go }: { go: (s: Screen) => void }) {
  const [tab, setTab] = useState("Tourist Spots");
  return (
    <ScreenFrame current="favorites" go={go} nav>
      <CatalogHeader eyebrow="SAVED FOR LATER" title="My Favorites" back={() => go("profile")}><p>Your personal collection of Cantilan places, flavors, activities, and people.</p></CatalogHeader>
      <div className="chips">{["Tourist Spots", "Food", "Activities", "Guides"].map((item) => <button className={tab === item ? "active" : ""} onClick={() => setTab(item)} key={item}>{item}</button>)}</div>
      <section className="page-pad favorites-list">
        {tab === "Tourist Spots" && <><ExploreCard image={photos.palawan} name="Ayoke Island" location="Cantilan, Surigao del Sur" distance="8.4 km away" description="A peaceful island escape saved for your next Cantilan day trip." go={go} /><ExploreCard image={photos.beach} name="Baluarte Beach" location="Cantilan coastline" distance="3.2 km away" description="A relaxed local beach for sunrise and family time." go={go} /></>}
        {tab === "Food" && localFoods.slice(0, 2).map((food) => <button className="catalog-card" key={food.name} onClick={() => go("foodDetail")}><img src={food.image} alt={food.name} /><div><h2>{food.name}</h2><p>{food.description}</p></div></button>)}
        {tab === "Activities" && <button className="activity-card" onClick={() => go("activityDetail")}><img src={photos.palawan} alt="Ayoke Island" /><div><span className="eyebrow">AYOKE ISLAND</span><h2>Ayoke Island Coastal Day</h2><p>Swimming, shoreline walks, and a locally guided island experience.</p></div></button>}
        {tab === "Guides" && <div className="guide-card"><GuideCompact guide={guides[0]} onClick={() => go("guide")} /></div>}
      </section>
    </ScreenFrame>
  );
}

function ProfileScreen({ go, openLogout }: { go: (s: Screen) => void; openLogout: () => void }) {
  const items: { icon: IconName; label: string; onClick?: () => void }[] = [
    { icon: "calendar", label: "My Bookings", onClick: () => go("bookings") },
    { icon: "heart", label: "Favorites", onClick: () => go("favorites") },
    { icon: "bell", label: "Notifications" },
    { icon: "settings", label: "Settings" },
    { icon: "help", label: "Help & Support" },
    { icon: "info", label: "About GuideGo" },
  ];
  return (
    <ScreenFrame current="profile" go={go} nav className="profile-screen">
      <div className="profile-hero">
        <div className="profile-top"><p className="eyebrow">YOUR CANTILAN TRAVEL SPACE</p><h1>My Profile</h1></div>
        <div className="user-profile-card"><div className="user-photo">JT<span /></div><div><h2>Jamie Torres</h2><p>jamie.torres@email.com</p><small><Icon name="pin" size={13} /> Cantilan, Surigao del Sur</small></div></div>
        <Button variant="secondary">Edit Profile</Button>
      </div>
      <div className="profile-menu">
        <span className="menu-label">MY GUIDEG0</span>
        {items.slice(0, 3).map((item) => <button key={item.label} onClick={item.onClick}><span><Icon name={item.icon} /></span><b>{item.label}</b>{item.label === "Notifications" && <em>3</em>}<Icon name="chevron" size={18} /></button>)}
        <span className="menu-label">GENERAL</span>
        {items.slice(3).map((item) => <button key={item.label}><span><Icon name={item.icon} /></span><b>{item.label}</b><Icon name="chevron" size={18} /></button>)}
        <button className="logout-row" onClick={openLogout}><span><Icon name="logout" /></span><b>Log Out</b><Icon name="chevron" size={18} /></button>
        <p className="app-version">GuideGo version 1.0 · Made for explorers</p>
      </div>
    </ScreenFrame>
  );
}

function LogoutDialog({ close, logout }: { close: () => void; logout: () => void }) {
  return (
    <div className="modal-backdrop" onClick={close}>
      <section className="logout-dialog" onClick={(e) => e.stopPropagation()}>
        <div className="logout-icon"><Icon name="logout" size={27} /></div>
        <h2>Leaving already?</h2>
        <p>Are you sure you want to log out? Your saved trips will be waiting when you return.</p>
        <div><Button variant="secondary" onClick={close}>Cancel</Button><Button onClick={logout}>Log Out</Button></div>
      </section>
    </div>
  );
}

export default function App() {
  const [screen, setScreen] = useState<Screen>("splash");
  const [logoutOpen, setLogoutOpen] = useState(false);
  const [selectedDestination, setSelectedDestination] = useState<TouristDestination>(() => touristDestinations.find((destination) => destination.id === "ayoke-island") || touristDestinations[0]);
  const [destinationCategory, setDestinationCategory] = useState<DestinationFilter>("Beaches");
  useEffect(() => {
    if (screen !== "splash") return;
    const timer = window.setTimeout(() => setScreen("login"), 1900);
    return () => window.clearTimeout(timer);
  }, [screen]);
  const current = useMemo(() => {
    const props = { go: setScreen };
    const openDestination = (destination: TouristDestination) => {
      setSelectedDestination(destination);
      setScreen("destination");
    };
    switch (screen) {
      case "splash": return <SplashScreen />;
      case "login": return <LoginScreen {...props} />;
      case "register": return <RegisterScreen {...props} />;
      case "home": return <HomeScreen {...props} />;
      case "explore": return <ExploreScreen {...props} openDestination={openDestination} category={destinationCategory} setCategory={setDestinationCategory} />;
      case "destination": return <DestinationScreen {...props} destination={selectedDestination} />;
      case "ai": return <AiScreen {...props} />;
      case "guides": return <GuideListScreen {...props} />;
      case "guide": return <GuideProfileScreen {...props} />;
      case "booking": return <BookingScreen {...props} />;
      case "confirmed": return <ConfirmationScreen {...props} />;
      case "guideChat": return <GuideChatScreen {...props} />;
      case "bookings": return <BookingsScreen {...props} />;
      case "food": return <FoodScreen {...props} />;
      case "foodDetail": return <FoodDetailScreen {...props} />;
      case "activities": return <ActivitiesScreen {...props} />;
      case "activityDetail": return <ActivityDetailScreen {...props} />;
      case "map": return <MapScreen {...props} />;
      case "favorites": return <FavoritesScreen {...props} />;
      case "profile": return <ProfileScreen {...props} openLogout={() => setLogoutOpen(true)} />;
    }
  }, [screen, selectedDestination, destinationCategory]);
  return (
    <div className="app-stage">
      <div className="phone-shell">{current}{logoutOpen && <LogoutDialog close={() => setLogoutOpen(false)} logout={() => { setLogoutOpen(false); setScreen("login"); }} />}</div>
    </div>
  );
}
