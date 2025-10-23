class User < ApplicationRecord
  ROLES = %w[staff manager admin].freeze

  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, uniqueness: true
  validates :role, inclusion: { in: ROLES }
end
