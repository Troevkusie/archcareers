class Employer < ApplicationRecord
  has_secure_password

  has_many :sessions, dependent: :destroy

  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :name, with: ->(name) { name.squish }

  validates :email, presence: true, uniqueness: true,
                  format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true, length: { in: 2..100 }, on: :update

  validates :password, length: { minimum: 8 }, allow_nil: true
end
