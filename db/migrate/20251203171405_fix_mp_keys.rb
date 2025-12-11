class FixMpKeys < ActiveRecord::Migration[7.2]
  def change
    remove_column :member_projects, :member_email, :string
    remove_column :member_projects, :project_name, :string

    add_reference :member_projects, :member, foreign_key: true
    add_reference :member_projects, :project, foreign_key: true
  end
end
