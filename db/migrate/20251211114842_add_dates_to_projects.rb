class AddDatesToProjects < ActiveRecord::Migration[7.2]
  def change
    add_column :projects, :start_date, :date
    add_column :projects, :end_date, :date
  end
end
