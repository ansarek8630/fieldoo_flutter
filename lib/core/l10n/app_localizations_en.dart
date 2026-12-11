// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'TurfMate';

  @override
  String get tagline => 'Find. Book. Play.';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get signInSubtitle => 'Sign in to book turfs and join matches';

  @override
  String get signIn => 'Sign In';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get passwordShort => 'Password must be at least 6 characters';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get createAccount => 'Create account';

  @override
  String get signInFailed => 'Sign in failed. Please try again.';

  @override
  String get language => 'العربية';

  @override
  String get homePlaceholder => 'Home – coming in the next page';

  @override
  String get createAccountTitle => 'Join TurfMate';

  @override
  String get createAccountSubtitle => 'Create your player profile in a minute';

  @override
  String get fullName => 'Full name';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get nameRequired => 'Your name is required';

  @override
  String get passwordsMismatch => 'Passwords do not match';

  @override
  String get addPhoto => 'Add profile photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get chooseGallery => 'Choose from gallery';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get accountCreateFailed =>
      'Could not create your account. Please try again.';

  @override
  String get tabTurfs => 'Turfs';

  @override
  String get tabMatches => 'Matches';

  @override
  String get tabChat => 'Chat';

  @override
  String get tabProfile => 'Profile';

  @override
  String get searchTurfs => 'Search turfs or areas';

  @override
  String get turfsNearYou => 'Turfs near you';

  @override
  String get noTurfsFound => 'No turfs match your search';

  @override
  String get retry => 'Retry';

  @override
  String get loadFailed => 'Could not load data';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get openNow => 'Open';

  @override
  String get closedNow => 'Closed';

  @override
  String perHour(int price) {
    return '$price AED / hour';
  }

  @override
  String get formats => 'Formats';

  @override
  String get openingHours => 'Opening hours';

  @override
  String get amenities => 'Amenities';

  @override
  String get bookNow => 'Book now';

  @override
  String get priceLabel => 'Price';

  @override
  String hoursRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get turfNotFound => 'This turf is no longer available';

  @override
  String get amenityParking => 'Parking';

  @override
  String get amenityFloodlights => 'Floodlights';

  @override
  String get amenityChangingRooms => 'Changing rooms';

  @override
  String get amenityShowers => 'Showers';

  @override
  String get amenityCafe => 'Cafe';

  @override
  String get amenityWifi => 'Wi-Fi';

  @override
  String get amenityWater => 'Drinking water';

  @override
  String get bookingTitle => 'Book your slot';

  @override
  String get selectDate => 'Select date';

  @override
  String get selectTime => 'Select time';

  @override
  String get duration => 'Duration';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get legendAvailable => 'Available';

  @override
  String get legendBooked => 'Booked';

  @override
  String get legendSelected => 'Selected';

  @override
  String get total => 'Total';

  @override
  String get confirmBooking => 'Confirm booking';

  @override
  String get selectTimeCta => 'Select a time';

  @override
  String get bookingConfirmed => 'Booking confirmed!';

  @override
  String bookingConfirmedMsg(String turf, String date, String time) {
    return '$turf\n$date · $time';
  }

  @override
  String get done => 'Done';

  @override
  String get bookingFailed => 'Booking failed. Please try again.';

  @override
  String get today => 'Today';

  @override
  String get matchesTitle => 'Open matches';

  @override
  String get allFilter => 'All';

  @override
  String get skillBeginner => 'Beginner';

  @override
  String get skillIntermediate => 'Intermediate';

  @override
  String get skillAdvanced => 'Advanced';

  @override
  String get join => 'Join';

  @override
  String get joined => 'Joined';

  @override
  String get matchFull => 'Full';

  @override
  String playersCount(int joined, int max) {
    return '$joined/$max players';
  }

  @override
  String perPlayer(int price) {
    return '$price AED / player';
  }

  @override
  String hostedBy(String name) {
    return 'Hosted by $name';
  }

  @override
  String spotsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spots left',
      one: '1 spot left',
    );
    return '$_temp0';
  }

  @override
  String get joinSuccess => 'You\'re in! See you on the pitch.';

  @override
  String get joinFailed => 'Could not join the match. Please try again.';

  @override
  String get noMatches => 'No open matches right now';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get noChats => 'No chats yet. Join a match to start chatting.';

  @override
  String get typeMessage => 'Type a message';

  @override
  String membersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String get messageSendFailed => 'Message not sent. Please try again.';

  @override
  String get noMessagesYet => 'Say hi to your teammates 👋';

  @override
  String get chatNotFound => 'This chat is no longer available';

  @override
  String get profileTitle => 'My profile';

  @override
  String get statMatches => 'Matches';

  @override
  String get statGoals => 'Goals';

  @override
  String get statWinRate => 'Win rate';

  @override
  String get positionGoalkeeper => 'Goalkeeper';

  @override
  String get positionDefender => 'Defender';

  @override
  String get positionMidfielder => 'Midfielder';

  @override
  String get positionForward => 'Forward';

  @override
  String memberSince(String date) {
    return 'Member since $date';
  }

  @override
  String get languageSetting => 'Language';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutBody =>
      'You will need to sign in again to book turfs and join matches.';

  @override
  String get cancel => 'Cancel';
}
