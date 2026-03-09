class PracticesController < ApplicationController
  before_action :authenticate_user!
  def index
    @practices = Practice.all
  end
  
  def show
    @practice = Practice.find(params[:id])

    @start_date = params[:start_date].present? ? Date.parse(params[:start_date]) : Date.current
    @end_date = params[:end_date].present? ? Date.parse(params[:end_date]) : Date.current

    respond_to do |format|
      format.html
    end
  end

  def new
    @practice = Practice.new
  end

  def create
    @practice = Practice.new(practice_params)
    if @practice.save
      redirect_to practices_path, notice: 'Practice was successfully created.'
    else
      render :new
    end
  end

  def edit
    @practice = Practice.find(params[:id])
  end

  def update
    @practice = Practice.find(params[:id])
    if @practice.update(practice_params)
      redirect_to practices_path, notice: 'Practice was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @practice = Practice.find(params[:id])
    @practice.destroy
    redirect_to practices_path, notice: 'Practice was successfully deleted.'
  end

  private

  def practice_params
    params.require(:practice).permit(:name, :description, :lead_id)
  end
end
