require "test_helper"

class UncannyValleyRolesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @uncanny_valley_role = uncanny_valley_roles(:one)
  end

  test "should get index" do
    get uncanny_valley_roles_url
    assert_response :success
  end

  test "should get new" do
    get new_uncanny_valley_role_url
    assert_response :success
  end

  test "should create uncanny_valley_role" do
    assert_difference("UncannyValleyRole.count") do
      post uncanny_valley_roles_url, params: { uncanny_valley_role: { action_physique: @uncanny_valley_role.action_physique, intention_utilisateur: @uncanny_valley_role.intention_utilisateur, role_sur_scene: @uncanny_valley_role.role_sur_scene } }
    end

    assert_redirected_to uncanny_valley_role_url(UncannyValleyRole.last)
  end

  test "should show uncanny_valley_role" do
    get uncanny_valley_role_url(@uncanny_valley_role)
    assert_response :success
  end

  test "should get edit" do
    get edit_uncanny_valley_role_url(@uncanny_valley_role)
    assert_response :success
  end

  test "should update uncanny_valley_role" do
    patch uncanny_valley_role_url(@uncanny_valley_role), params: { uncanny_valley_role: { action_physique: @uncanny_valley_role.action_physique, intention_utilisateur: @uncanny_valley_role.intention_utilisateur, role_sur_scene: @uncanny_valley_role.role_sur_scene } }
    assert_redirected_to uncanny_valley_role_url(@uncanny_valley_role)
  end

  test "should destroy uncanny_valley_role" do
    assert_difference("UncannyValleyRole.count", -1) do
      delete uncanny_valley_role_url(@uncanny_valley_role)
    end

    assert_redirected_to uncanny_valley_roles_url
  end
end
