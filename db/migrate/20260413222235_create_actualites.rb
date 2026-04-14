class CreateActualites < ActiveRecord::Migration[8.1]
  def change
    create_table :actualites do |t|
      t.string :titre
      t.text :contenu
      t.date :date_publication
      t.boolean :publie

      t.timestamps
    end
  end
end
