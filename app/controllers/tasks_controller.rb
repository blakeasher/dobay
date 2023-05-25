class TasksController < ApplicationController
  before_action :set_assignees
  before_action :set_task, only: %i[show edit update]
  before_action :authorize_admin!, only: %i[new create]
  before_action :authorize_member!, only: %i[edit update]
  before_action :authenticate_user!, except: %i[index show]

  def index
    @tasks = Task.all.includes(:assignee).order(completed_at: :desc, created_at: :desc)
  end

  def show; end

  def new
    @task = Task.new
  end

  def edit; end

  def create
    @task = Task.new(author_id: current_user.id, assignee_id: current_user.id, **task_params)
    msg = "Success! Task created."

    respond_to do |f|
      if @task.save
        f.turbo_stream { flash.now[:notice] = msg }
        f.html { redirect_to task_url(@task), notice: msg }
      else
        f.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    msg = "Success! Task updated."

    respond_to do |f|
      if @task.update(task_params)
        f.turbo_stream { flash.now[:notice] = msg }
        f.html { redirect_to task_url(@task), notice: msg }
      else
        f.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def set_assignees
    @assignees = User.pluck(:email, :id)
  end

  def task_params
    params.require(:task).permit(:title, :completed_at, :assignee_id)
  end
end
