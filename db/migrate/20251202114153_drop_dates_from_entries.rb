class DropDatesFromEntries < ActiveRecord::Migration[7.2]
  def change
    remove_column :entries, :date_created, :date
    remove_column :entries, :date_modified, :date
  end
end
