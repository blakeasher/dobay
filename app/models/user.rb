# frozen_string_literal: true

class User < ApplicationRecord
  MEMBER_ROLES = %w[member admin]

  devise :database_authenticatable, :registerable, :validatable

  enum :role, %i[user member admin]

  has_many :tasks, foreign_key: :assignee_id

  validates :email, uniqueness: { case_sensitive: false }, presence: true,
                    'valid_email_2/email': { mx: true, disallow_subaddressing: true }
  validate :email_domain

  def task_authorized?
    User::MEMBER_ROLES.include?(role)
  end

  private

  def email_domain
    errors.add(:email, 'has an invalid domain') if email&.match(/gmail|hotmail|yahoo/i)
  end
end
