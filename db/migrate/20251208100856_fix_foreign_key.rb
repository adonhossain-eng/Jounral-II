class FixForeignKey < ActiveRecord::Migration[7.2]
  def change
    remove_column :members, :manager_id, :bigint
    add_reference :members, :manager, foreign_key: { to_table: :members }
  end
end
