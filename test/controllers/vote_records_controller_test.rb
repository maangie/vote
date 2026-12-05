require "test_helper"

class VoteRecordsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @vote_record = vote_records(:alice_holiday)
  end

  test "should get index" do
    get vote_records_url
    assert_response :success
  end

  test "should get new" do
    get new_vote_record_url
    assert_response :success
  end

  test "should create vote_record" do
    assert_difference("VoteRecord.count") do
      post vote_records_url, params: { vote_record: { is_yes: @vote_record.is_yes, question_id: @vote_record.question_id, voter_id: @vote_record.voter_id } }
    end

    assert_redirected_to vote_record_url(VoteRecord.last)
  end

  test "should show vote_record" do
    get vote_record_url(@vote_record)
    assert_response :success
  end

  test "should get edit" do
    get edit_vote_record_url(@vote_record)
    assert_response :success
  end

  test "should update vote_record" do
    patch vote_record_url(@vote_record), params: { vote_record: { is_yes: @vote_record.is_yes, question_id: @vote_record.question_id, voter_id: @vote_record.voter_id } }
    assert_redirected_to vote_record_url(@vote_record)
  end

  test "should destroy vote_record" do
    assert_difference("VoteRecord.count", -1) do
      delete vote_record_url(@vote_record)
    end

    assert_redirected_to vote_records_url
  end
end
