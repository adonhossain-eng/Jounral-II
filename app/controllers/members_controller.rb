class MembersController < ApplicationController
  def index
    @members = Member.all
  end
  
  def show
    @member = Member.find(params[:id])
  end
  
  def new
    @member = Member.new
    @practices = Practice.all
  end
  
  def create
    @member = Member.new(member_params)
    if @member.save
      redirect_to members_path
    else
      render :new
    end
  end

  def edit
    @member = Member.find(params[:id])
    @practices = Practice.all
  end

  def update
    @member = Member.find(params[:id])
    if @member.update(member_params)
      redirect_to members_path, notice: 'Member was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @member = Member.find(params[:id])
    @member.destroy
    redirect_to members_path, notice: 'Member was successfully deleted.'
  end
  
  private

  def member_params
    params.require(:member).permit(:email, :name, :role, :practice_id, :manager_email, :cv_link)
  end
end
