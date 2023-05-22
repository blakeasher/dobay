# frozen_string_literal: true

class UserPresenter
  def initialize(user)
    @user = user
  end

  delegate :id, :email, :role, to: :user

  def full_name
    if user.first_name.empty? || user.last_name.empty?
      email[0..1]
    else
      [user.first_name, user.last_name].join(' ')
    end
  end

  def created_at
    user.created_at.strftime('%m/%d/%Y')
  end

  private

  attr_reader :user
end
