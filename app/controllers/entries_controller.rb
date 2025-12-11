class EntriesController < ApplicationController

  def index
    @entries = Entry.all
  end

  def new
    @entry = Entry.new
  end

  def create
    @entry = Entry.new(entry_params)
    if @entry.save
      redirect_to root_path, notice: "Entry created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def view
    @entry = Entry.find(params[:id])
    render :view
  end

  def edit
    @entry = Entry.find(params[:id])
  end

  def update
    @entry = Entry.find(params[:id])
    if @entry.update(entry_params)
      redirect_to root_path, notice: "Entry updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @entry = Entry.find(params[:id])
    @entry.destroy
    redirect_to entries_path, notice: "Entry deleted successfully."
  end

  private

  def entry_params
    params.require(:entry).permit(:title, :content)
  end

end
