class CreateEntries < ActiveRecord::Migration[7.2]
  def change
    create_table :entries do |t|
      t.string :title
      t.text :content
      t.date :date_created
      t.date :date_modified
      t.timestamps
    end
  end
end
