class RenameIntruductionToIntroduction < ActiveRecord::Migration[7.2]
  def change
    rename_column :users, :intruduction, :introduction
  end
end
