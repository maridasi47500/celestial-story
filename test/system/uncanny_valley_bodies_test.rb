require "application_system_test_case"

class UncannyValleyBodiesTest < ApplicationSystemTestCase
  setup do
    @uncanny_valley_body = uncanny_valley_bodies(:one)
  end

  test "visiting the index" do
    visit uncanny_valley_bodies_url
    assert_selector "h1", text: "Uncanny valley bodies"
  end

  test "should create uncanny valley body" do
    visit uncanny_valley_bodies_url
    click_on "New uncanny valley body"

    fill_in "Corps simule", with: @uncanny_valley_body.corps_simule
    fill_in "Rate", with: @uncanny_valley_body.rate
    fill_in "Revendication", with: @uncanny_valley_body.revendication
    click_on "Create Uncanny valley body"

    assert_text "Uncanny valley body was successfully created"
    click_on "Back"
  end

  test "should update Uncanny valley body" do
    visit uncanny_valley_body_url(@uncanny_valley_body)
    click_on "Edit this uncanny valley body", match: :first

    fill_in "Corps simule", with: @uncanny_valley_body.corps_simule
    fill_in "Rate", with: @uncanny_valley_body.rate
    fill_in "Revendication", with: @uncanny_valley_body.revendication
    click_on "Update Uncanny valley body"

    assert_text "Uncanny valley body was successfully updated"
    click_on "Back"
  end

  test "should destroy Uncanny valley body" do
    visit uncanny_valley_body_url(@uncanny_valley_body)
    click_on "Destroy this uncanny valley body", match: :first

    assert_text "Uncanny valley body was successfully destroyed"
  end
end
