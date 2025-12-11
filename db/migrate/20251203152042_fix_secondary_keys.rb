class FixSecondaryKeys < ActiveRecord::Migration[7.2]
  def change
    remove_column :projects, :client, :string
    add_column :projects, :client_id, :integer
    add_foreign_key :projects, :clients, column: :client_id, primary_key: :id

    remove_column :members, :practice, :string
    add_column :members, :practice_id, :integer
    add_foreign_key :members, :practices, column: :practice_id, primary_key: :id
  end
end
