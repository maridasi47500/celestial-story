require "test_helper"

class UncannyValleyBodiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @uncanny_valley_body = uncanny_valley_bodies(:one)
  end

  test "should get index" do
    get uncanny_valley_bodies_url
    assert_response :success
  end

  test "should get new" do
    get new_uncanny_valley_body_url
    assert_response :success
  end

  test "should create uncanny_valley_body" do
    assert_difference("UncannyValleyBody.count") do
      post uncanny_valley_bodies_url, params: { uncanny_valley_body: { corps_simule: @uncanny_valley_body.corps_simule, rate: @uncanny_valley_body.rate, revendication: @uncanny_valley_body.revendication } }
    end

    assert_redirected_to uncanny_valley_body_url(UncannyValleyBody.last)
  end

  test "should show uncanny_valley_body" do
    get uncanny_valley_body_url(@uncanny_valley_body)
    assert_response :success
  end

  test "should get edit" do
    get edit_uncanny_valley_body_url(@uncanny_valley_body)
    assert_response :success
  end

  test "should update uncanny_valley_body" do
    patch uncanny_valley_body_url(@uncanny_valley_body), params: { uncanny_valley_body: { corps_simule: @uncanny_valley_body.corps_simule, rate: @uncanny_valley_body.rate, revendication: @uncanny_valley_body.revendication } }
    assert_redirected_to uncanny_valley_body_url(@uncanny_valley_body)
  end

  test "should destroy uncanny_valley_body" do
    assert_difference("UncannyValleyBody.count", -1) do
      delete uncanny_valley_body_url(@uncanny_valley_body)
    end

    assert_redirected_to uncanny_valley_bodies_url
  end
end
