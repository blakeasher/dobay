require 'rails_helper'

RSpec.describe 'tasks/show', type: :view do
  let(:user) { User.create!(first_name: 'Leia', email: 'leia@email.com', password: 'verysecure') }
  let(:task) { Task.create!(title: 'Message Obi-Wan Kenobi', author_id: user.id, assignee_id: user.id) }

  before(:each) { assign(:task, task) }

  it 'renders attributes in <p>' do
    render
    expect(rendered).to match(/Message Obi-Wan Kenobi/)
  end
end
