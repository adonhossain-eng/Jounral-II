class RemoveAuthorEmailFromUpdates < ActiveRecord::Migration[7.2]
  def change
    remove_column :updates, :author_email, :string
    add_reference :updates, :member, foreign_key: true
  end
end
