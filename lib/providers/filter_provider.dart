import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  String? quickDate;      
  DateTime? startDate;     
  DateTime? endDate;      
  String? status;          
  String? customer;        

  
  void setQuickDate(String? val) {
    quickDate = val;
    
    if (val != "Custom") {
      startDate = null;
      endDate = null;
    }
    notifyListeners();
  }

 
  void setDateRange(DateTime? start, DateTime? end) {
    startDate = start;
    endDate = end;
    quickDate = "Custom"; 
    notifyListeners();
  }


  void setStatus(String val) {
    status = val;
    notifyListeners();
  }

  
  void setCustomer(String? val) {
    customer = val;
    notifyListeners();
  }

  void reset() {
    quickDate = null;
    startDate = null;
    endDate = null;
    status = null;
    customer = null;
    notifyListeners();
  }

  Map<String, dynamic> get activeFilters => {
        "quickDate": quickDate,
        "startDate": startDate?.toIso8601String(),
        "endDate": endDate?.toIso8601String(),
        "status": status,
        "customer": customer,
      };
}
