require "application_system_test_case"

class UncannyValleyRolesTest < ApplicationSystemTestCase
  setup do
    @uncanny_valley_role = uncanny_valley_roles(:one)
  end

  test "visiting the index" do
    visit uncanny_valley_roles_url
    assert_selector "h1", text: "Uncanny valley roles"
  end

  test "should create uncanny valley role" do
    visit uncanny_valley_roles_url
    click_on "New uncanny valley role"

    fill_in "Action physique", with: @uncanny_valley_role.action_physique
    fill_in "Intention utilisateur", with: @uncanny_valley_role.intention_utilisateur
    fill_in "Role sur scene", with: @uncanny_valley_role.role_sur_scene
    click_on "Create Uncanny valley role"

    assert_text "Uncanny valley role was successfully created"
    click_on "Back"
  end

  test "should update Uncanny valley role" do
    visit uncanny_valley_role_url(@uncanny_valley_role)
    click_on "Edit this uncanny valley role", match: :first

    fill_in "Action physique", with: @uncanny_valley_role.action_physique
    fill_in "Intention utilisateur", with: @uncanny_valley_role.intention_utilisateur
    fill_in "Role sur scene", with: @uncanny_valley_role.role_sur_scene
    click_on "Update Uncanny valley role"

    assert_text "Uncanny valley role was successfully updated"
    click_on "Back"
  end

  test "should destroy Uncanny valley role" do
    visit uncanny_valley_role_url(@uncanny_valley_role)
    click_on "Destroy this uncanny valley role", match: :first

    assert_text "Uncanny valley role was successfully destroyed"
  end
end
