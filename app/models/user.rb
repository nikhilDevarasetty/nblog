class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :stories

  normalizes :email_address, with: ->(e) { e.strip.downcase }
  normalizes :first_name, with: ->(e) { e.strip.downcase }
  normalizes :last_name, with: ->(e) { e.strip.downcase }

  alias_attribute :email, :email_address

  private

  def name
    "#{first_name.to_s.capitalize} #{last_name}".strip
  end
end
