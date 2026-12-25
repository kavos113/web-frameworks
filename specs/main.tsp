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
}

model BookDetail {
  ...Book;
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

model HoldingDetail {
  ...Holding;
  available: boolean;
  reservation: Reservation[]; // only "waiting"
}

model BookWithHoldings {
  ...Book;
  holding_detalis: HoldingDetail[];
}

@route("/books")
@tag("books")
namespace Books {
  @get
  op list(): {
    @statusCode statusCode: 200;
    @body books: BookWithHoldings[];
  };

  @get
  op get(@path id: string):
    | {
        @statusCode statusCode: 200;
        @body book: BookDetail;
      }
    | {
        @statusCode statusCode: 404;
        @body error: NotFoundError;
      };

  @post
  op create(@body body: NewBook): {
    @statusCode statusCode: 201;
    @body book: BookDetail;
  };

  @patch
  op update(@path id: string, @body body: BookDetail):
    | {
        @statusCode statusCode: 200;
        @body book: BookDetail;
      }
    | {
        @statusCode statusCode: 404;
        @body error: NotFoundError;
      };

  @delete
  op delete(@path id: string):
    | {
        @statusCode statusCode: 204;
      }
    | {
        @statusCode statusCode: 403;
        @body error: ForbiddenError;
      }
    | {
        @statusCode statusCode: 404;
        @body error: NotFoundError;
      };

  model NewBook {
    isbn: string;
    title: string;
    creators: string[];
    publisher: string;
    published_date: plainDate;
    pages: int32;
    language: string;
    abstract: string;
  }
}

@error
model NotFoundError {
  message: string;
}

@error
model ForbiddenError {
  message: string;
}
