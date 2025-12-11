class CreateUpdates < ActiveRecord::Migration[7.2]
  def change
    create_table :updates do |t|
      t.string :title
      t.string :author_email
      t.string :project
      t.text :content

      t.timestamps
    end
  end
end
