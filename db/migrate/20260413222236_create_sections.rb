class CreateSections < ActiveRecord::Migration[8.1]
  def change
    create_table :sections do |t|
      t.integer :numero
      t.string :nom
      t.string :siege
      t.string :email
      t.boolean :active
      t.text :description

      t.timestamps
    end
  end
end
