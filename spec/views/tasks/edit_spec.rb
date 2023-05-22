require 'rails_helper'

RSpec.describe 'tasks/edit', type: :view do
  let(:user) { User.create!(first_name: 'Leia', email: 'leia@email.com', password: 'verysecure') }
  let(:task) { Task.create!(title: 'Message Obi-Wan Kenobi', author_id: user.id, assignee_id: user.id) }

  before(:each) do
    assign(:task, task)
    assign(:assignees, User.pluck(:email, :id))
  end

  it 'renders the edit task form' do
    sign_in user
    render

    assert_select 'form[action=?][method=?]', task_path(task), 'post' do
      assert_select 'input[name=?]', 'task[title]'
    end
  end
end
