enum Routes {
  splash('/splash'),
  introOne('/intro_one'),
  introTwo('intro_two'),
  introThree('intro_three'),
  signup('/signup'),
  phoneNumber('phone_number'),
  opt('opt'),
  surveyRegister('/survey_register'),
  surveyVerify('survey_verify'),
  surveyProfile('/survey_profile'),
  surveyCongratulation('survey_congratulation'),
  login('/login'),
  newUserOnboard('/new_user_onboard'),
  homeOnboard('/homeOnboard'),
  home('/home'),
  userProfile('user_profile'),
  blockUser('block_user'),
  call('/call'),
  connected('connected'),
  userLikeYou('user_like_you'),
  chat('/chat');

  const Routes(this.path);
  final String path;
}

enum ButtonType { enabledButton, disableButton, outlineButton, greyButton, textInfoButton }

enum UserCountry {
  AF('Afghanistan', '+93', '🇺🇸', 'USD'),
  AL('Albania', '+20', '🇺🇸', 'USD'),
  DZ('Algeria', '+355', '🇺🇸', 'USD'),
  AD('Andorra', '+244', '🇺🇸', 'USD'),
  AQ('Antiqua ', '+1', '🇺🇸', 'USD'),
  AR('Argentina', '+1', '🇺🇸', 'USD'),
  AM('Armenia', '+374', '🇺🇸', 'USD'),
  US('United States', '+1', '🇺🇸', 'USD'),
  AE('United Arabain Emirates', '+971', '🇦🇪', 'AED'),
  AT('Austria', '+43', '🇦🇹', 'EUR'),
  BE('Belgium', '+32', '🇧🇪', 'EUR'),
  BG('Bulgaria', '+359', '🇧🇬', 'BGN'),
  CH('Switzerland', '+41', '🇨🇭', 'CHF'),
  CZ('Czech Republic', '+420', '🇨🇿', 'CZK'),
  DE('Germany', '+49', '🇩🇪', 'EUR'),
  DK('Denmark', '+45', '🇩🇰', 'DKK'),
  PT('Portugal', '+351', '🇵🇹', 'EUR'),
  EE('Estonia', '+372', '🇪🇪', 'EUR'),
  ES('Spain', '+34', '🇪🇸', 'EUR'),
  GB('United Kingdom', '+44', '🇬🇧', 'GBP'),
  FI('Finland', '+358', '🇫🇮', 'EUR'),
  IT('Italy', '+39', '🇮🇹', 'EUR'),
  FR('France', '+33', '🇫🇷', 'EUR'),
  LV('Latvia', '+371', '🇱🇻', 'EUR'),
  LT('Lithuania', '+370', '🇱🇹', 'EUR'),
  NL('Netherlands', '+31', '🇳🇱', 'EUR'),
  NO('Norway', '+47', '🇳🇴', 'NOK'),
  PL('Poland', '+48', '🇵🇱', 'PLN'),
  RO('Romania', '+40', '🇷🇴', 'RON'),
  SE('Sweden', '+46', '🇸🇪', 'SEK'),
  UA('Ukraine', '+380', '🇺🇦', 'UAH');

  const UserCountry(this.title, this.value, this.flagEmoji, this.currency);
  final String title;
  final String value;
  final String flagEmoji;
  final String currency;
}

enum Languages {
  en_EN('English', ''),
  fr_FR('France', ''),
  fr_FR2('France', ''),
  fr_FR3('France', ''),
  fr_FR4('France', ''),
  fr_FR5('France', ''),
  fr_FR6('France', ''),
  fr_FR7('France', ''),
  fr_FR8('France', ''),
  fr_FR9('France', ''),
  fr_FR10('France', '');

  const Languages(this.title, this.value);
  final String title;
  final String value;
}

enum Prompt1 {
  prompt_1_1('What are you prefer between Dog and Cat 1-1?', ''),
  prompt_1_2('What are you prefer between Dog and Cat 1-2?', ''),
  prompt_1_3('What are you prefer between Dog and Cat 1-3?', ''),
  prompt_1_4('What are you prefer between Dog and Cat 1-4?', ''),
  prompt_1_5('What are you prefer between Dog and Cat 1-5?', ''),
  prompt_1_6('What are you prefer between Dog and Cat 1-6?', ''),
  prompt_1_7('What are you prefer between Dog and Cat 1-7?', ''),
  prompt_1_8('What are you prefer between Dog and Cat 1-8?', ''),
  prompt_1_9('What are you prefer between Dog and Cat 1-9?', ''),
  prompt_1_10('What are you prefer between Dog and Cat 1-10?', ''),
  prompt_1_11('What are you prefer between Dog and Cat 1-11?', ''),
  prompt_1_12('What are you prefer between Dog and Cat 1-12?', '');

  const Prompt1(this.title, this.value);
  final String title;
  final String value;
}

enum Prompt2 {
  prompt_2_1('What are you prefer between Dog and Cat 2-1?', ''),
  prompt_2_2('What are you prefer between Dog and Cat 2-2?', ''),
  prompt_2_3('What are you prefer between Dog and Cat 2-3?', ''),
  prompt_2_4('What are you prefer between Dog and Cat 2-4?', ''),
  prompt_2_5('What are you prefer between Dog and Cat 2-5?', ''),
  prompt_2_6('What are you prefer between Dog and Cat 2-6?', ''),
  prompt_2_7('What are you prefer between Dog and Cat 2-7?', ''),
  prompt_2_8('What are you prefer between Dog and Cat 2-8?', ''),
  prompt_2_9('What are you prefer between Dog and Cat 2-9?', ''),
  prompt_2_10('What are you prefer between Dog and Cat 2-10?', ''),
  prompt_2_11('What are you prefer between Dog and Cat 2-11?', ''),
  prompt_2_12('What are you prefer between Dog and Cat 2-12?', '');

  const Prompt2(this.title, this.value);
  final String title;
  final String value;
}

enum Prompt3 {
  prompt_3_1('What are you prefer between Dog and Cat? 3-1', ''),
  prompt_3_2('What are you prefer between Dog and Cat? 3-2', ''),
  prompt_3_3('What are you prefer between Dog and Cat? 3-3', ''),
  prompt_3_4('What are you prefer between Dog and Cat? 3-4', ''),
  prompt_3_5('What are you prefer between Dog and Cat? 3-5', ''),
  prompt_3_6('What are you prefer between Dog and Cat? 3-6', ''),
  prompt_3_7('What are you prefer between Dog and Cat? 3-7', ''),
  prompt_3_8('What are you prefer between Dog and Cat? 3-8', ''),
  prompt_3_9('What are you prefer between Dog and Cat? 3-9', ''),
  prompt_3_10('What are you prefer between Dog and Cat? 3-10', ''),
  prompt_3_11('What are you prefer between Dog and Cat? 3-11', ''),
  prompt_3_12('What are you prefer between Dog and Cat? 3-12', '');

  const Prompt3(this.title, this.value);
  final String title;
  final String value;
}

enum SelectorDateType { day, month, year }

enum SnackBarDismissType { onTap, onSwipe, none }

enum SnackBarPosition { top, bottom }

enum CallState { audioWait, videoWait, audioCall, videoCall }