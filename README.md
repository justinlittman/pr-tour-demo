# Shelf

A small lending-library app: members borrow books, and reserve them when they're out.

This repository is the demo for [PR Tour](https://github.com/justinlittman/code-reviews). Its open pull request, **Let unclaimed holds expire**, is the one the PR Tour guide walks through. Clone it and generate your own tour:

```sh
git clone https://github.com/justinlittman/pr-tour-demo
cd pr-tour-demo
pr-tour
```

## Running Shelf

```sh
bin/setup      # installs gems, prepares the database, and starts the server
bin/rails db:seed
bin/rails test
```

How borrowing and reservations work is in [docs/circulation.md](docs/circulation.md).
