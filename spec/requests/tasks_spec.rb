require 'rails_helper'

RSpec.describe 'Tasks', type: :request do
  let(:admin) { User.create(email: 'admin@example.com', role: :admin, password: 'password123') }
  let(:member) { User.create(email: 'member@example.com', role: :member, password: 'password123') }
  let(:user) { User.create(email: 'user@example.com', role: :user, password: 'password123') }
  let(:task) { Task.create(title: 'Fly to Tatooine', author_id: user.id, assignee_id: user.id) }

  describe 'GET /tasks' do
    it 'is successful' do
      get tasks_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET /tasks/:id' do
    it 'is successful' do
      get task_path(task)

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET /tasks/new' do
    it 'succeeds' do
      login_as(admin)
      get new_task_path

      expect(response).to have_http_status(:ok)
    end

    context 'when unauthorized' do
      it 'redirects non-logged-in users' do
        get new_task_path

        expect(response).to redirect_to(root_path)
      end

      it 'redirects prohibited users' do
        login_as(user)
        get new_task_path

        expect(response).to redirect_to(root_path)

        login_as(member)
        get new_task_path

        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'POST /tasks' do
    let(:task) { Task.new }

    it 'succeeds' do
      login_as(admin)
      post tasks_path, params: { task: { title: 'Order pizza' } }

      expect(response).to redirect_to(tasks_path)
    end

    context 'when unauthorized' do
      it 'redirects non-logged-in users' do
        post tasks_path, params: { task: { title: 'Order pizza' } }

        expect(response).to redirect_to(root_path)
      end

      it 'redirects prohibited users' do
        login_as(user)
        post tasks_path, params: { task: { title: 'Order pizza' } }

        expect(response).to redirect_to(root_path)

        login_as(member)
        post tasks_path, params: { task: { title: 'Order pizza' } }

        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'GET /tasks/edit' do
    it 'succeeds' do
      login_as(member)
      get edit_task_path(task)

      expect(response).to have_http_status(:ok)

      login_as(admin)
      get edit_task_path(task)

      expect(response).to have_http_status(:ok)
    end

    context 'when unauthorized' do
      it 'redirects non-logged-in users' do
        get edit_task_path(task)

        expect(response).to redirect_to(root_path)
      end

      it 'redirects prohibited users' do
        login_as(user)
        get edit_task_path(task)

        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'PUT /tasks/edit' do
    it 'succeeds for assigned members' do
      member_task = Task.create(title: 'Fly to Tatooine', author_id: user.id, assignee_id: member.id)

      login_as(member)

      put task_path(member_task), params: { task: { completed_at: Time.now } }

      expect(response).to redirect_to(task_path(member_task))
    end

    it 'succeeds for admins' do
      login_as(admin)
      put task_path(task), params: { task: { completed_at: Time.now } }

      expect(response).to redirect_to(task_path(task))
    end

    context 'when unauthorized' do
      it 'errors for non-admin non-assignees' do
        login_as(member)
        put task_path(task), params: { task: { completed_at: Time.now } }

        expect(response).to have_http_status(:unprocessable_entity)
      end

      it 'redirects non-logged-in users' do
        put task_path(task), params: { task: { completed_at: Time.now } }

        expect(response).to redirect_to(root_path)
      end

      it 'redirects prohibited users' do
        login_as(user)
        put task_path(task), params: { task: { completed_at: Time.now } }

        expect(response).to redirect_to(root_path)
      end
    end
  end
end
