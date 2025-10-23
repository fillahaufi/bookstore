class DashboardController < ApplicationController
  def index
    @book_count = Book.count
    @user_count = User.count
    @recent_books = Book.order(created_at: :desc).limit(5)
    @recent_users = User.order(created_at: :desc).limit(5)
  end
end
