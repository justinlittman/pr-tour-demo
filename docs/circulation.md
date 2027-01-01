# Circulation

## Loans

A member borrows a book for 21 days (`Loan::LOAN_PERIOD`). A loan is overdue from the day after its due date until the book comes back.

## Holds

When a book is on loan, a member can place a hold on it. Holds form a queue per book, in the order they were placed (`Hold#position`).

When the book is returned, `Loan` tells the book, and the book offers itself to the first pending hold: that hold is marked notified and `HoldReadyJob` emails the member. The book is then set aside for them for three days (`Hold::PICKUP_WINDOW`), and the book's page counts down the time left.

A hold ends when the member borrows the book, which fulfills it; when they cancel; or when the pickup window closes. `ExpireHoldsJob` runs hourly, expires each hold whose window has closed, emails its member, and offers the book to the next hold in the queue.

A member can have only one pending hold per book.
