class CreateMembres < ActiveRecord::Migration[8.1]
  def change
    create_table :membres do |t|
      t.string :nom
      t.string :prenom
      t.string :role
      t.string :email
      t.references :section, null: false, foreign_key: true

      t.timestamps
    end
  end
end
