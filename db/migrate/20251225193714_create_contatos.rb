class CreateContatos < ActiveRecord::Migration[8.1]
  def change
    create_table :contatos do |t|
      t.string :nome, null: false
      t.string :telefone, null: false

      t.timestamps
    end

    add_index :contatos, :telefone, unique: true
  end
end
