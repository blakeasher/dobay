require 'rails_helper'

RSpec.describe 'tasks/new', type: :view do
  let(:user) { User.create!(first_name: 'Leia', email: 'leia@email.com', password: 'verysecure') }
  let(:task) { Task.new }

  before(:each) do
    assign(:task, task)
    assign(:assignees, User.pluck(:email, :id))
  end

  it 'renders new task form' do
    sign_in user
    render

    assert_select 'form[action=?][method=?]', tasks_path, 'post' do
      assert_select 'input[name=?]', 'task[title]'
    end
  end
end
