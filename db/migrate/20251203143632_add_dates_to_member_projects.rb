class AddDatesToMemberProjects < ActiveRecord::Migration[7.2]
  def change
    add_column :member_projects, :start_date, :date
    add_column :member_projects, :end_date, :date
  end
end
