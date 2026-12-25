// import "@typespec/http";

// using Http;
// @service(#{ title: "Widget Service" })
// namespace DemoService;

// model Widget {
//   id: string;
//   weight: int32;
//   color: "red" | "blue";
// }

// model WidgetList {
//   items: Widget[];
// }

// @error
// model Error {
//   code: int32;
//   message: string;
// }

// model AnalyzeResult {
//   id: string;
//   analysis: string;
// }

// @route("/widgets")
// @tag("Widgets")
// interface Widgets {
//   /** List widgets */
//   @get list(): WidgetList | Error;
//   /** Read widgets */
//   @get read(@path id: string): Widget | Error;
//   /** Create a widget */
//   @post create(@body body: Widget): Widget | Error;
//   /** Update a widget */
//   @patch update(@path id: string, @body body: MergePatchUpdate<Widget>): Widget | Error;
//   /** Delete a widget */
//   @delete delete(@path id: string): void | Error;

//   /** Analyze a widget */
//   @route("{id}/analyze") @post analyze(@path id: string): AnalyzeResult | Error;
// }
import "@typespec/http";

using Http;

@service(#{ title: "library service" })
namespace LibraryService;

model Book {
  id: string;
  isbn: string;
  title: string;
  creators: string[];
  publisher: string;
  published_date: plainDate;
  pages: int32;
  language: string;
  abstract: string;
}

// 502.12 Ka ならndc_high = 502, ndc_low = 12, capital = "Ka"
model RequestID {
  ndc_high: int32;
  ndc_low: int32;
  capital: string;
}

model Holding {
  id: string;
  book_id: string;
  request_id: RequestID;
  location: string;
}

model Loan {
  holding_id: string;
  user_id: string;
  status: "free" | "lending" | "returned";
  checkout_date: plainDate;
  due_date: plainDate;
  renew_count: int32;
  lend_location: string;
}

model Reservation {
  holding_id: string;
  user_id: string;
  status: "waiting" | "lent" | "cancelled";
  reserved_at: plainTime;
}

model User {
  id: string;
  name: string;
  email: string;
  password: string;
  is_admin: boolean;
  remind_before_days: int32;
}

