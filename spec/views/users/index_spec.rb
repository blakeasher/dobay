require 'rails_helper'

RSpec.describe "users/index", type: :view do
  before(:each) do
    users = [
      User.create!(first_name: "Leia", last_name: "Solo", email: "leia@email.com", password: "verysecure"),
    ].map { |user| UserPresenter.new(user) }

    assign(:users, users)
  end

  it "renders a list of users" do
    render

    assert_select 'th', text: "Users", count: 1
    assert_select 'tr>td', text: "Leia Solo", count: 1
  end
end
