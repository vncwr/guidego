enum AppScreen {
  splash,
  login,
  register,
  home,
  explore,
  destination,
  ai,
  guides,
  guide,
  booking,
  confirmed,
  guideChat,
  bookings,
  food,
  foodDetail,
  activities,
  activityDetail,
  map,
  favorites,
  profile,
}

enum DestinationFilter {
  allSpots('All Spots'),
  beaches('Beaches'),
  islands('Islands'),
  nature('Nature'),
  cultural('Cultural'),
  rivers('Rivers');

  const DestinationFilter(this.label);
  final String label;
}

enum AvatarPalette { coral, blue, gold }

enum BookingStatus { upcoming, completed, cancelled }

class TouristDestination {
  const TouristDestination({
    required this.id,
    required this.category,
    required this.name,
    required this.image,
    required this.gallery,
    required this.location,
    required this.distance,
    required this.distanceKm,
    required this.rating,
    required this.eyebrow,
    required this.description,
    required this.about,
    required this.bestTime,
    required this.travelTime,
    required this.activities,
    required this.tips,
  });

  final String id;
  final DestinationFilter category;
  final String name;
  final String image;
  final List<String> gallery;
  final String location;
  final String distance;
  final double distanceKm;
  final String rating;
  final String eyebrow;
  final String description;
  final String about;
  final String bestTime;
  final String travelTime;
  final List<String> activities;
  final String tips;
}

class GuideTour {
  const GuideTour({
    required this.id,
    required this.durationLabel,
    required this.title,
    required this.location,
    required this.image,
    required this.rating,
    required this.maxGuests,
    required this.price,
  });

  final String id;
  final String durationLabel;
  final String title;
  final String location;
  final String image;
  final String rating;
  final int maxGuests;
  final int price;
}

class LocalGuide {
  const LocalGuide({
    required this.id,
    required this.name,
    required this.firstName,
    required this.initials,
    required this.palette,
    required this.rating,
    required this.reviews,
    required this.yearsExperience,
    required this.toursHosted,
    required this.languages,
    required this.specialty,
    required this.startingPrice,
    required this.about,
    required this.pills,
    required this.availableTours,
    required this.reviewAuthor,
    required this.reviewInitials,
    required this.reviewPalette,
    required this.reviewRating,
    required this.reviewTimeAgo,
    required this.reviewQuote,
  });

  final String id;
  final String name;
  final String firstName;
  final String initials;
  final AvatarPalette palette;
  final String rating;
  final int reviews;
  final int yearsExperience;
  final int toursHosted;
  final String languages;
  final String specialty;
  final int startingPrice;
  final String about;
  final List<String> pills;
  final List<GuideTour> availableTours;
  final String reviewAuthor;
  final String reviewInitials;
  final AvatarPalette reviewPalette;
  final String reviewRating;
  final String reviewTimeAgo;
  final String reviewQuote;
}

class LocalFood {
  const LocalFood({
    required this.id,
    required this.name,
    required this.categories,
    required this.image,
    required this.place,
    required this.placeDetail,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.eyebrow,
    required this.description,
    required this.about,
    required this.bestTime,
  });

  final String id;
  final String name;
  final List<String> categories;
  final String image;
  final String place;
  final String placeDetail;
  final String price;
  final String rating;
  final int reviews;
  final String eyebrow;
  final String description;
  final String about;
  final String bestTime;
}

class CantilanActivity {
  const CantilanActivity({
    required this.id,
    required this.name,
    required this.categories,
    required this.image,
    required this.location,
    required this.fullLocation,
    required this.duration,
    required this.level,
    required this.levelNote,
    required this.eyebrow,
    required this.description,
    required this.experience,
    required this.whatToBring,
    required this.recommendedGuideId,
  });

  final String id;
  final String name;
  final List<String> categories;
  final String image;
  final String location;
  final String fullLocation;
  final String duration;
  final String level;
  final String levelNote;
  final String eyebrow;
  final String description;
  final String experience;
  final List<String> whatToBring;
  final String recommendedGuideId;
}

class BookingRecord {
  const BookingRecord({
    required this.id,
    required this.reference,
    required this.tourTitle,
    required this.shortHeadline,
    required this.locationEyebrow,
    required this.location,
    required this.image,
    required this.guide,
    required this.shortDate,
    required this.fullDate,
    required this.time,
    required this.guests,
    required this.tourPrice,
    required this.serviceFee,
    required this.status,
    this.specialRequests = '',
  });

  final String id;
  final String reference;
  final String tourTitle;
  final String shortHeadline;
  final String locationEyebrow;
  final String location;
  final String image;
  final LocalGuide guide;
  final String shortDate;
  final String fullDate;
  final String time;
  final int guests;
  final int tourPrice;
  final int serviceFee;
  final BookingStatus status;
  final String specialRequests;

  int get totalPrice => tourPrice + serviceFee;
}

class ChatMessage {
  const ChatMessage({required this.text, required this.isUser});

  final String text;
  final bool isUser;
}

String formatPeso(int amount) {
  final str = amount.toString();
  final buf = StringBuffer();
  for (var i = 0; i < str.length; i++) {
    final posFromRight = str.length - i;
    buf.write(str[i]);
    if (posFromRight > 1 && posFromRight % 3 == 1) {
      buf.write(',');
    }
  }
  return '₱${buf.toString()}';
}
