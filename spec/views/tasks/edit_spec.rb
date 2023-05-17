require 'rails_helper'

RSpec.describe 'tasks/edit', type: :view do
  let(:user) { User.create!(first_name: 'Leia', email: 'leia@email.com', password: 'verysecure') }
  let(:task) { Task.create!(title: 'Message Obi-Wan Kenobi', author_id: user.id, assignee_id: user.id) }

  before(:each) do
    assign(:task, task)
  end

  it 'renders the edit task form' do
    render

    assert_select 'form[action=?][method=?]', task_path(task), 'post' do
      assert_select 'input[name=?]', 'task[title]'
    end
  end
end
