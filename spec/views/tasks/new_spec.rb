require 'rails_helper'

RSpec.describe 'tasks/new', type: :view do
  let(:user) { User.create!(first_name: 'Leia', email: 'leia@email.com', password: 'verysecure') }
  let(:task) { Task.new }

  before(:each) { assign(:task, task) }

  it 'renders new task form' do
    render

    assert_select 'form[action=?][method=?]', tasks_path, 'post' do
      assert_select 'input[name=?]', 'task[title]'
    end
  end
end
