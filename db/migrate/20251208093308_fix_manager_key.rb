class FixManagerKey < ActiveRecord::Migration[7.2]
  def change
    remove_column :members, :manager_email, :string
    add_column :members, :manager_id, :bigint
    add_foreign_key :members, :members, column: :manager_id
  end
end
