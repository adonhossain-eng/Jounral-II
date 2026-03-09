class AddConfidentialToProjects < ActiveRecord::Migration[7.2]
  def change
    add_column :projects, :confidential, :boolean, default: false
  end
end
