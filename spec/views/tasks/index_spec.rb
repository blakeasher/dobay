require 'rails_helper'

RSpec.describe 'tasks/index', type: :view do
  let(:user) { User.create!(first_name: 'Grogu', email: 'grogu@email.com', password: 'verysecure') }
  let(:tasks) do
    [
      Task.create!(title: 'Learn the Way of the Mandalore', author_id: user.id, assignee_id: user.id),
      Task.create!(title: 'Complete Jedi training', author_id: user.id, assignee_id: user.id)
    ]
  end

  before(:each) { assign(:tasks, tasks) }

  it 'renders a list of tasks' do
    render
    expect(rendered).to match(/Learn the Way of the Mandalore/)
    expect(rendered).to match(/Complete Jedi training/)
  end
end
