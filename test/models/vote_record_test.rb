require "test_helper"

# VoteRecord のテスト。
class VoteRecordTest < ActiveSupport::TestCase
  # 賛成・反対・棄権がそれぞれ true・false・nil として記録されることを確かめる。
  #
  # 戻り値:: なし
  test "賛成・反対・棄権を記録する" do
    voter = voters(:bob)
    { "yes" => true, "no" => false, "abstain" => nil }.each do |vote_value, expected|
      question = Question.create!(body: vote_value, start: 1.day.ago, end: 1.day.from_now)

      is_yes = VoteRecord.record_one_vote(question, voter, vote_value).reload.is_yes

      expected.nil? ? assert_nil(is_yes, vote_value) : assert_equal(expected, is_yes, vote_value)
    end
  end

  # 投票済みの質問には二重に記録しないことを確かめる。
  #
  # 戻り値:: なし
  test "投票済みの質問には記録しない" do
    assert_no_difference -> { VoteRecord.count } do
      assert_nil VoteRecord.record_one_vote(questions(:holiday), voters(:alice), "no")
    end
    assert vote_records(:alice_holiday).reload.is_yes
  end

  # まとめて記録するとき、「Your vote?」のままの質問や存在しない質問は飛ばすことを確かめる。
  #
  # 戻り値:: なし
  test "まとめて記録するとき未選択や存在しない質問は飛ばす" do
    votes = ActionController::Parameters.new(
      questions(:lunch).id.to_s => "yes", questions(:holiday).id.to_s => "no_vote", "0" => "no"
    )

    assert_difference -> { VoteRecord.count }, 1 do
      VoteRecord.record_votes(votes, voters(:bob))
    end
    assert VoteRecord.find_by!(voter: voters(:bob), question: questions(:lunch)).is_yes
  end

  # 票が無ければ何もしないことを確かめる。
  #
  # 戻り値:: なし
  test "票が無ければ何もしない" do
    assert_no_difference -> { VoteRecord.count } do
      VoteRecord.record_votes(nil, voters(:bob))
    end
  end
end
