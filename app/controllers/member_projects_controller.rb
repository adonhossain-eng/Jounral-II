class MemberProjectsController < ApplicationController
  before_action :authenticate_user!
  def new
    @member_project = MemberProject.new
    @members = Member.where(id: current_user.member.id)
      .or(Member.where(manager_id: current_user.member.id))
      .or(Member.where(practice_id: current_user.member.practice_id))
    @projects = Project.all

    if params[:project_id]
      @member_project.project_id = params[:project_id]
    end
    if params[:member_id]
      @member_project.member_id = params[:member_id]
    end

    respond_to do |format|
      format.html
    end
  end

  def edit
    @member_project = MemberProject.find(params[:id])
  end

  def update
    @member_project = MemberProject.find(params[:id])
    if @member_project.update(member_project_params)
      redirect_to show_member_path(@member_project.member), notice: "Member project assignment updated successfully."
    else
      render :edit
    end
  end
  
  def create
    @member_project = MemberProject.new(member_project_params)

    if @member_project.save
      redirect_to show_project_path(@member_project.project), notice: "Member project assignment created successfully."
    else
      redirect_to show_project_path(@member_project.project), alert: "Failed to create member project assignment."
    end
  end

  def destroy
    @member_project = MemberProject.find(params[:id])
    member = @member_project.member
    @member_project.destroy
    redirect_to show_member_path(member), notice: "Member project assignment removed successfully."
  end

  private

  def member_project_params
    params.require(:member_project).permit(:member_id, :project_id, :start_date, :end_date)
  end
end
