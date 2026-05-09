class CreateUncannyValleyRoles < ActiveRecord::Migration[8.0]
  def change
    create_table :uncanny_valley_roles do |t|
      t.text :role_sur_scene
      t.text :action_physique
      t.text :intention_utilisateur

      t.timestamps
    end
  end
end
