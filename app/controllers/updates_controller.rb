class UpdatesController < ApplicationController
  def index
    @updates = Update.order(created_at: :desc).limit(20)
  end

  def show
    @update = Update.find(params[:id])
  end

  def new
    @update = Update.new
  end

  def create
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

  def update_params
    params.require(:update).permit(:title, :author_email, :project, :content)
  end
end
