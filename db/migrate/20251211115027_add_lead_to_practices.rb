class AddLeadToPractices < ActiveRecord::Migration[7.2]
  def change
    add_reference :practices, :lead, foreign_key: { to_table: :members }
  end
end
