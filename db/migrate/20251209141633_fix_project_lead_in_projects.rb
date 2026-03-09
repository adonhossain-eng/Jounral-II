class FixProjectLeadInProjects < ActiveRecord::Migration[7.2]
  def change
    remove_column :projects, :lead_email, :string
    add_column :projects, :lead_id, :bigint
    add_foreign_key :projects, :members, column: :lead_id
  end
end
