class CreateMemberProjects < ActiveRecord::Migration[7.2]
  def change
    create_table :member_projects do |t|
      t.string :member_email
      t.string :project_name

      t.timestamps
    end
  end
end
