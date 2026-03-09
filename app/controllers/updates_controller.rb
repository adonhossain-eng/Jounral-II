class UpdatesController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @updates = Update.order(created_at: :desc).limit(20)
  end

  def show
    @update = Update.find(params[:id])

    if params[:project_id]
      @project = Project.find(params[:project_id])
    end
  end

  def new
    @update = Update.new
    @available_projects = Project.joins(:member_projects)
          .where(member_projects: { member_id: current_user.member.id })
  end

  def create
    update_params = update_security_params
    update_params[:member_id] = current_user.member.id

    @update = Update.new(update_params)
    if @update.save
      redirect_to @update, notice: 'Update was successfully created.'
    else
      render :new
    end
  end

  def edit
    @update = Update.find(params[:id])
  end

  def update
    @update = Update.find(params[:id])
    if @update.update(update_params)
      redirect_to updates_path, notice: 'Update was successfully updated.'
    else
      render :edit
    end
  end

  private

  def update_security_params
    params.require(:update).permit(:title, :project_id, :content)
  end
end
