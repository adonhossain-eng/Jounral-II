class AddImageToMembers < ActiveRecord::Migration[7.2]
  def change
    add_column :members, :image, :string
  end
end
