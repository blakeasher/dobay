require 'rails_helper'

RSpec.describe 'users/index', type: :view do
  let(:users) do
    [
      User.create!(first_name: 'Leia', last_name: 'Solo', email: 'leia@email.com', password: 'verysecure'),
      User.create!(email: 'C3PO@email.com', password: 'verysecure')
    ].map { |user| UserPresenter.new(user) }
  end

  before(:each) do
    assign(:users, users)
  end

  it 'renders a list of users' do
    render

    expect(rendered).to match(/c3po@email.com/)
    expect(rendered).to match(/leia@email.com/)
  end
end
