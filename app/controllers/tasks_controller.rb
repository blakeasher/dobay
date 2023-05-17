class TasksController < ApplicationController
  before_action :set_task, only: %i[show edit update]
  before_action :authorize_admin!, only: %i[new create]
  before_action :authorize_member!, only: %i[edit update]
  before_action :authenticate_user!, except: %i[index show]

  def index
    @tasks = Task.all
  end

  def show; end

  def new
    @task = Task.new
  end

  def edit; end

  def create
    @task = Task.new(author_id: current_user.id, assignee_id: current_user.id, **task_params)

    respond_to do |format|
      if @task.save
        format.turbo_stream
        format.html { redirect_to task_url(@task), notice: "Task was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if current_user.admin? || @task.assignee == current_user
        @task.update(task_params)
      else
        @task.errors.add(:updater, "is not an assignee")
      end

      if @task.errors.any?
        format.html { render :edit, status: :unprocessable_entity }
      else
        format.html { redirect_to task_url(@task), notice: 'Task was successfully updated.' }
      end
    end
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :completed_at)
  end
end
