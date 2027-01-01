# Circulation

## Loans

A member borrows a book for 21 days (`Loan::LOAN_PERIOD`). A loan is overdue from the day after its due date until the book comes back.

## Reservations

When a book is on loan, a member can reserve it. Reservations form a queue per book, in the order they were made (`Reservation#position`).

When the book is returned, `Loan` tells the book, and the book offers itself to the first pending reservation: that reservation is marked notified and `ReservationReadyJob` emails the member. The book is then set aside for them. It stays set aside until they borrow it, which fulfills the reservation, or cancel.

A member can hold only one pending reservation per book.
