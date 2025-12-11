class CreateMembers < ActiveRecord::Migration[7.2]
  def change
    create_table :members do |t|
      t.string :email
      t.string :name
      t.string :role
      t.string :practice
      t.string :manager_email
      t.string :cv_link

      t.timestamps
    end
  end
end
