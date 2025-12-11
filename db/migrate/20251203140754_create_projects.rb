class CreateProjects < ActiveRecord::Migration[7.2]
  def change
    create_table :projects do |t|
      t.string :name
      t.string :overview
      t.string :client
      t.string :lead_email

      t.timestamps
    end
  end
end
