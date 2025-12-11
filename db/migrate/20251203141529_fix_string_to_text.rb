class FixStringToText < ActiveRecord::Migration[7.2]
  def change
    change_column :projects, :overview, :text
    change_column :clients, :overview, :text
    change_column :updates, :content, :text
    change_column :practices, :description, :text
  end
end
