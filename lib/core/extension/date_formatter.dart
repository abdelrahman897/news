import 'package:timeago/timeago.dart' as timeago;

extension DateFormatter on String{
  String convertTimeToAgo(String languageCode){

    try{
      DateTime dateTime = DateTime.parse(this).toLocal();
      if (languageCode == 'ar') {
        timeago.setLocaleMessages('ar', timeago.ArMessages());
      }
      return timeago.format(dateTime, locale: languageCode);
    }catch(error){
      return this;
    }
  }

}