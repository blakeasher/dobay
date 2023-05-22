require 'rails_helper'

RSpec.describe 'users/edit', type: :view do
  let(:user) { User.create(email: 'test@email.com') }
  let(:admin) { User.create(email: 'admin@example.com', role: :admin) }

  before(:each) do
    assign(:user, user)
    assign(:roles, User.roles.keys)
  end

  it 'renders edit user form' do
    sign_in admin
    render

    assert_select 'form[action=?][method=?]', users_path, 'post' do
      assert_select 'input[name=?]', 'user[email]'
    end
  end
end
