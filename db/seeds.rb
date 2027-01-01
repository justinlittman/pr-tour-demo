ada = Member.find_or_create_by!(email: "ada@example.org") { |m| m.name = "Ada Okafor" }
ben = Member.find_or_create_by!(email: "ben@example.org") { |m| m.name = "Ben Tanaka" }
cleo = Member.find_or_create_by!(email: "cleo@example.org") { |m| m.name = "Cleo Ruiz" }

[
  [ "The Left Hand of Darkness", "Ursula K. Le Guin", "9780441478125" ],
  [ "Middlemarch", "George Eliot", "9780141439549" ],
  [ "Kindred", "Octavia E. Butler", "9780807083697" ],
  [ "The Remains of the Day", "Kazuo Ishiguro", "9780679731726" ]
].each do |title, author, isbn|
  Book.find_or_create_by!(isbn: isbn) { |b| b.title = title; b.author = author }
end

kindred = Book.find_by!(isbn: "9780807083697")
kindred.loans.find_or_create_by!(member: ben, returned_at: nil)
kindred.reservations.find_or_create_by!(member: cleo)
kindred.reservations.find_or_create_by!(member: ada)
