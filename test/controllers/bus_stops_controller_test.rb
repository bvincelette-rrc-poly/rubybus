require "test_helper"

class BusStopsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get bus_stops_index_url
    assert_response :success
  end

  test "should get show" do
    get bus_stops_show_url
    assert_response :success
  end

  test "should get about" do
    get bus_stops_about_url
    assert_response :success
  end
end
