class RemoveProjectFromUpdates < ActiveRecord::Migration[7.2]
  def change
    remove_column :updates, :project, :string
    add_reference :updates, :project, foreign_key: true
  end
end
