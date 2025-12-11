class RenamePictureLinkToImage < ActiveRecord::Migration[7.2]
  def change
    rename_column :clients, :picture_link, :image
  end
end
