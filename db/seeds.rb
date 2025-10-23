users = [
  { name: "Opi Gudboi", email: "opi@gmail.com", role: "manager" },
  { name: "Riki Supri", email: "jordan@gmail.com", role: "staff" },
  { name: "Deni kulbet", email: "priya@gmail.com", role: "admin" }
]

users.each do |attributes|
  user = User.find_or_initialize_by(email: attributes[:email])
  user.update!(attributes)
end

books = [
  {
    title: "Test seed book 1",
    author: "Stephen Covey",
    description: "this is a good book, trust",
    published_on: Date.new(1999, 10, 20),
    price: 12,
    stock: 8
  },
  {
    title: "How to be a millionaire",
    author: "JK. Bowling",
    description: "Hands-on to be a king.",
    published_on: Date.new(2022, 1, 4),
    price: 30,
    stock: 12
  },
  {
    title: "Last good book",
    author: "John Snow",
    description: "look at my name, it's good.",
    published_on: Date.new(2008, 8, 1),
    price: 37,
    stock: 5
  }
]

books.each do |attributes|
  book = Book.find_or_initialize_by(title: attributes[:title], author: attributes[:author])
  book.update!(attributes)
end
