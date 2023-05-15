# frozen_string_literal: true

class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :validatable

  enum :role, %i[user member admin]

  validates :email, uniqueness: { case_sensitive: false }
  validates :email, presence: true, 'valid_email_2/email': { mx: true, disallow_subaddressing: true }
  validate :email_domain

  private

  def email_domain
    errors.add(:email, 'has an invalid domain') if email&.match(/gmail|hotmail|yahoo/i)
  end
end
