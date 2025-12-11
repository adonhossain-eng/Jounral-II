class MemberProjectsController < ApplicationController
  def new
    @member_project = MemberProject.new
    @members = Member.all
    @projects = Project.all
  end

  def edit
    @member_project = MemberProject.find(params[:id])
    @members = Member.all
    @projects = Project.all
  end

  def update
    @member_project = MemberProject.find(params[:id])
    if @member_project.update(member_project_params)
      redirect_to member_path(@member_project.member), notice: "Member project assignment updated successfully."
    else
      render :edit
    end
  end
  
  def create
    @member_project = MemberProject.new(member_project_params)

    if @member_project.save
      redirect_to member_path(@member_project.member), notice: "Member project assignment created successfully."
    else
      redirect_to member_path(@member_project.member), alert: "Failed to create member project assignment."
    end
  end

  def destroy
    @member_project = MemberProject.find(params[:id])
    member = @member_project.member
    if @member_project.destroy
      redirect_to member_path(member), notice: "Member project assignment removed successfully."
    else
      redirect_to member_path(member), alert: "Failed to remove member project assignment."
    end
  end

  private

  def member_project_params
    params.require(:member_project).permit(:member_id, :project_id, :start_date, :end_date)
  end
end
