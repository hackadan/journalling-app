require "test_helper"

class ActiveTrackersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @active_tracker = active_trackers(:one)
  end

  test "should get index" do
    get active_trackers_url
    assert_response :success
  end

  test "should get new" do
    get new_active_tracker_url
    assert_response :success
  end

  test "should create active_tracker" do
    assert_difference("ActiveTracker.count") do
      post active_trackers_url, params: { active_tracker: {} }
    end

    assert_redirected_to active_tracker_url(ActiveTracker.last)
  end

  test "should show active_tracker" do
    get active_tracker_url(@active_tracker)
    assert_response :success
  end

  test "should get edit" do
    get edit_active_tracker_url(@active_tracker)
    assert_response :success
  end

  test "should update active_tracker" do
    patch active_tracker_url(@active_tracker), params: { active_tracker: {} }
    assert_redirected_to active_tracker_url(@active_tracker)
  end

  test "should destroy active_tracker" do
    assert_difference("ActiveTracker.count", -1) do
      delete active_tracker_url(@active_tracker)
    end

    assert_redirected_to active_trackers_url
  end
end
