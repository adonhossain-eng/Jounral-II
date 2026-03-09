class LevelsController < ApplicationController
  before_action :authenticate_user!
  def index
    @levels = Level.all
  end

  def new
    @level = Level.new
  end

  def create
    @level = Level.new(level_params)
    if @level.save
      redirect_to levels_path, notice: 'Level created successfully.'
    else
      render :new
    end
  end

  private

  def level_params
    params.require(:level).permit(:name, :rank, :perms_str)
  end
end