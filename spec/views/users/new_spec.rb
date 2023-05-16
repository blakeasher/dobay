require 'rails_helper'

RSpec.describe "users/new", type: :view do
  before(:each) do
    assign(:user, User.new(email: "test@email.com"))
  end

  let(:admin) { User.create(email: 'admin@example.com', role: :admin) }

  it "renders new user form" do
    sign_in admin
    render

    assert_select "form[action=?][method=?]", users_path, "post" do

      assert_select "input[name=?]", "user[email]"
    end
  end
end
