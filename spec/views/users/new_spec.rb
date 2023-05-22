require 'rails_helper'

RSpec.describe 'users/new', type: :view do
  let(:user) { User.new(email: 'test@email.com') }
  let(:admin) { User.create(email: 'admin@example.com', role: :admin) }

  before(:each) do
    assign(:user, user)
    assign(:roles, User.roles.keys)
  end

  it 'renders new user form' do
    sign_in admin
    render

    assert_select 'form[action=?][method=?]', users_path, 'post' do
      assert_select 'input[name=?]', 'user[email]'
    end
  end
end
