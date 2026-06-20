class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      t.timestamps
      t.string :post
      t.text :description
    end
  end
end
