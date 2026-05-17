class RequestCode {

  /// Authentication Section
  static const String SIGN_IN = "method/login";
  static const String FORGOT_PASSWORD = "method/frappe.core.doctype.user.user.reset_password";
  static const String UPDATE_PASS = "method/frappe.core.doctype.user.user.update_password";

  // static const String ITEMS = "resource/Item";
  // static const String ITEM_GROUP = "resource/Item Group";
  // static const String GROUP_ATTRIBUTE = "resource/Item Attribute Name";
  static const String ITEM_WITH_GROUP = "method/get_items_with_details";

  static const String HELP = "https://uat.comfortlinings.com/kb/help/help";
  static const String REPORT = "method/frappe.desk.query_report.run";

  static const String GET_INDIAN_STATE = "method/get_indian_states";


  /// Home Section
  static const String BANNER = "resource/Banner Images";
  static const String SALES_OREDER = "resource/Sales Order";


  /// Customer Section
  static const String CUSTOMER = "resource/Customer";
  static const String CONTACT = "resource/Contact";
  static const String ADDRESS = "resource/Address";


  /// Sales Partner Section
  static const String USER_ADDRESS = "method/get_addresses_for_sales_partner";
  static const String SALES_ORDER_DEPT_PRINT = "method/frappe.utils.print_format.download_pdf";


  /// User Master Section
  static const String EMPLOYEE = "resource/Employee"; // /HR-EMP-00008"; // FOR DETAIL
  static const String AGENT = "resource/Sales Partner";
  static const String SUPPLIER = "resource/Supplier"; // /test supplier"; // FOR DETAIL
  static const String SALES_PARTNER = "resource/Sales Partner";
  static const String DEPARTMENT = "resource/Department";
  static const String DESIGNATION = "resource/Designation";
  static const String BRANCH = "resource/Branch";


  /// Delivery Note Section
  static const String CREATE_DELIVERY_NOTE = "method/erpnext.stock.doctype.delivery_note.delivery_note.create_delivery_note_from_sales_orders";
  static const String DELIVERY_NOTE = "resource/Delivery Note";
  static const String DELIVERY_NOTE_NEW = "resource/Delivery\ Note";

  static const String REPORT_REQUEST_CODE = "method/frappe.desk.query_report.run?report_name=";
  static const String PENDING_DELIVERY_NOTE = "${REPORT_REQUEST_CODE}Delivery Pending Report";


  /// Bleaching Section
  static const String BLEACHING = "resource/Bleaching Ratio";
  static const String BLEACHING_CALCULATE = "method/calculate_chemical_composition";

  /// Admin Home Screen Graphs Data
  static const String AGENT_SALES_GRAPH = "${REPORT_REQUEST_CODE}Agent-wise Sales Order";
  static const String SALES_TRENDS_GRAPH = "${REPORT_REQUEST_CODE}Sales Order Trends";
  static const String ITEM_WISE_GRAPH = "${REPORT_REQUEST_CODE}Item-wise Sales History";
  static const String TOP_CUSTOMER_GRAPH = "${REPORT_REQUEST_CODE}Delivery Note Trends";

}
