import 'package:flutter/foundation.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';

class GuideGoController extends ChangeNotifier {
  GuideGoController({AppScreen initialScreen = AppScreen.splash})
    : _screen = initialScreen,
      _selectedDestination = cantilanDestinations.firstWhere(
        (d) => d.id == 'ayoke-island',
        orElse: () => cantilanDestinations.first,
      ),
      _selectedGuide = cantilanGuides.first,
      _selectedTour = cantilanGuides.first.availableTours.first,
      _selectedFood = cantilanFoods.first,
      _selectedActivity = cantilanActivities.first,
      _aiMessages = List<ChatMessage>.from(initialAiConversation),
      _guideMessages = List<ChatMessage>.from(initialGuideChatMessages) {
    final defaultUpcoming = BookingRecord(
      id: 'bk-1',
      reference: 'GG-260618-42',
      tourTitle: 'Ayoke Island Coastal Escape',
      shortHeadline: 'Coastal Escape',
      locationEyebrow: 'AYOKE ISLAND, CANTILAN',
      location: 'Cantilan, Surigao del Sur',
      image: AppPhotos.boat,
      guide: cantilanGuides.first,
      shortDate: 'Jun 18',
      fullDate: 'JUNE 18, 2026',
      time: '8:00 AM',
      guests: 2,
      tourPrice: 1800,
      serviceFee: 180,
      status: BookingStatus.upcoming,
    );
    _latestBooking = defaultUpcoming;
    _upcomingBookings.add(defaultUpcoming);
    _completedBookings.add(
      BookingRecord(
        id: 'bk-0',
        reference: 'GG-260304-19',
        tourTitle: 'Cantilan River & Food Story',
        shortHeadline: 'River & Food Story',
        locationEyebrow: 'CANTILAN RIVER, POBLACION',
        location: 'Cantilan, Surigao del Sur',
        image: AppPhotos.river,
        guide: cantilanGuides[1],
        shortDate: 'Mar 04',
        fullDate: 'MARCH 04, 2026',
        time: '8:00 AM',
        guests: 2,
        tourPrice: 1500,
        serviceFee: 150,
        status: BookingStatus.completed,
      ),
    );
  }

  AppScreen _screen;
  final List<AppScreen> _history = [];
  bool _logoutOpen = false;

  DestinationFilter _destinationCategory = DestinationFilter.beaches;
  TouristDestination _selectedDestination;
  LocalGuide _selectedGuide;
  GuideTour _selectedTour;
  LocalFood _selectedFood;
  CantilanActivity _selectedActivity;

  late BookingRecord _latestBooking;
  final List<BookingRecord> _upcomingBookings = [];
  final List<BookingRecord> _completedBookings = [];
  final List<BookingRecord> _cancelledBookings = [];

  final Set<String> _favoriteDestinationIds = {
    'ayoke-island',
    'baluarte-beach',
  };
  final Set<String> _favoriteFoodIds = {'kinilaw', 'inihaw-na-isda'};
  final Set<String> _favoriteActivityIds = {'ayoke-coastal-day'};
  final Set<String> _favoriteGuideIds = {'mara-dela-cruz'};

  final List<ChatMessage> _aiMessages;
  final List<ChatMessage> _guideMessages;

  String _userName = 'Jamie Torres';
  String _userEmail = 'jamie.torres@email.com';
  String _userLocation = 'Cantilan, Surigao del Sur';

  // Getters
  AppScreen get screen => _screen;
  bool get logoutOpen => _logoutOpen;
  DestinationFilter get destinationCategory => _destinationCategory;
  TouristDestination get selectedDestination => _selectedDestination;
  LocalGuide get selectedGuide => _selectedGuide;
  GuideTour get selectedTour => _selectedTour;
  LocalFood get selectedFood => _selectedFood;
  CantilanActivity get selectedActivity => _selectedActivity;
  BookingRecord get latestBooking => _latestBooking;
  List<BookingRecord> get upcomingBookings =>
      List.unmodifiable(_upcomingBookings);
  List<BookingRecord> get completedBookings =>
      List.unmodifiable(_completedBookings);
  List<BookingRecord> get cancelledBookings =>
      List.unmodifiable(_cancelledBookings);
  List<ChatMessage> get aiMessages => List.unmodifiable(_aiMessages);
  List<ChatMessage> get guideMessages => List.unmodifiable(_guideMessages);

  String get userName => _userName;
  String get userEmail => _userEmail;
  String get userLocation => _userLocation;
  String get userInitials {
    final parts = _userName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'JT';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  bool get canPop => _history.isNotEmpty;

  // Navigation
  void go(AppScreen next, {bool clearHistory = false}) {
    if (next == _screen) return;
    if (clearHistory) {
      _history.clear();
    } else if (_screen != AppScreen.splash) {
      _history.add(_screen);
      if (_history.length > 20) {
        _history.removeAt(0);
      }
    }
    _screen = next;
    notifyListeners();
  }

  void goBack(AppScreen fallback) {
    if (_history.isNotEmpty) {
      _screen = _history.removeLast();
    } else {
      _screen = fallback;
    }
    notifyListeners();
  }

  void setDestinationCategory(DestinationFilter category) {
    if (_destinationCategory == category) return;
    _destinationCategory = category;
    notifyListeners();
  }

  void openDestination(TouristDestination destination) {
    _selectedDestination = destination;
    go(AppScreen.destination);
  }

  void openDestinationById(String id) {
    final match = cantilanDestinations.firstWhere(
      (d) => d.id == id,
      orElse: () => cantilanDestinations.first,
    );
    openDestination(match);
  }

  void openGuide(LocalGuide guide) {
    _selectedGuide = guide;
    _selectedTour = guide.availableTours.first;
    go(AppScreen.guide);
  }

  void selectTour(GuideTour tour) {
    _selectedTour = tour;
    notifyListeners();
  }

  void openFood(LocalFood food) {
    _selectedFood = food;
    go(AppScreen.foodDetail);
  }

  void openActivity(CantilanActivity activity) {
    _selectedActivity = activity;
    go(AppScreen.activityDetail);
  }

  // Favorites
  bool isDestinationFavorite(String id) => _favoriteDestinationIds.contains(id);
  bool isFoodFavorite(String id) => _favoriteFoodIds.contains(id);
  bool isActivityFavorite(String id) => _favoriteActivityIds.contains(id);
  bool isGuideFavorite(String id) => _favoriteGuideIds.contains(id);

  void toggleDestinationFavorite(String id) {
    if (!_favoriteDestinationIds.remove(id)) {
      _favoriteDestinationIds.add(id);
    }
    notifyListeners();
  }

  void toggleFoodFavorite(String id) {
    if (!_favoriteFoodIds.remove(id)) {
      _favoriteFoodIds.add(id);
    }
    notifyListeners();
  }

  void toggleActivityFavorite(String id) {
    if (!_favoriteActivityIds.remove(id)) {
      _favoriteActivityIds.add(id);
    }
    notifyListeners();
  }

  void toggleGuideFavorite(String id) {
    if (!_favoriteGuideIds.remove(id)) {
      _favoriteGuideIds.add(id);
    }
    notifyListeners();
  }

  List<TouristDestination> get favoriteDestinations => cantilanDestinations
      .where((d) => _favoriteDestinationIds.contains(d.id))
      .toList();

  List<LocalFood> get favoriteFoods =>
      cantilanFoods.where((f) => _favoriteFoodIds.contains(f.id)).toList();

  List<CantilanActivity> get favoriteActivities => cantilanActivities
      .where((a) => _favoriteActivityIds.contains(a.id))
      .toList();

  List<LocalGuide> get favoriteGuides =>
      cantilanGuides.where((g) => _favoriteGuideIds.contains(g.id)).toList();

  // Booking
  void confirmBooking({
    required String shortDate,
    required String time,
    required int guests,
    required String specialRequests,
  }) {
    final dayNum = shortDate.split(' ').last;
    final tourPrice = _selectedTour.price;
    final serviceFee = (tourPrice * 0.10).round();
    final record = BookingRecord(
      id: 'bk-${DateTime.now().millisecondsSinceEpoch}',
      reference: 'GG-2606$dayNum-${40 + guests}',
      tourTitle: _selectedTour.title,
      shortHeadline: _selectedTour.title.replaceFirst('Ayoke Island ', ''),
      locationEyebrow: _selectedTour.location.toUpperCase(),
      location: 'Cantilan, Surigao del Sur',
      image: _selectedTour.image,
      guide: _selectedGuide,
      shortDate: shortDate,
      fullDate: 'JUNE $dayNum, 2026',
      time: time,
      guests: guests,
      tourPrice: tourPrice,
      serviceFee: serviceFee,
      status: BookingStatus.upcoming,
      specialRequests: specialRequests.trim(),
    );
    _latestBooking = record;
    _upcomingBookings.insert(0, record);
    go(AppScreen.confirmed);
  }

  void viewBookingDetail(BookingRecord record) {
    _latestBooking = record;
    go(AppScreen.confirmed);
  }

  // Chats
  void sendAiMessage(String rawText) {
    final text = rawText.trim();
    if (text.isEmpty) return;
    _aiMessages.add(ChatMessage(text: text, isUser: true));
    _aiMessages.add(
      ChatMessage(text: generateCantilanAiReply(text), isUser: false),
    );
    notifyListeners();
  }

  void sendGuideMessage(String rawText) {
    final text = rawText.trim();
    if (text.isEmpty) return;
    _guideMessages.add(ChatMessage(text: text, isUser: true));
    notifyListeners();
  }

  // Profile & logout
  void updateProfile({
    required String name,
    required String email,
    required String location,
  }) {
    if (name.trim().isNotEmpty) _userName = name.trim();
    if (email.trim().isNotEmpty) _userEmail = email.trim();
    if (location.trim().isNotEmpty) _userLocation = location.trim();
    notifyListeners();
  }

  void setLogoutOpen(bool open) {
    if (_logoutOpen == open) return;
    _logoutOpen = open;
    notifyListeners();
  }

  void performLogout() {
    _logoutOpen = false;
    go(AppScreen.login, clearHistory: true);
  }
}
