class CreateLevels < ActiveRecord::Migration[7.2]
  def change
    create_table :levels do |t|
      t.string :name
      t.integer :rank
      t.text :perms_str

      t.timestamps
    end
    add_reference :members, :level, foreign_key: true
  end
end
