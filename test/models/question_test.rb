require "test_helper"

# Question のテスト。
class QuestionTest < ActiveSupport::TestCase
  # 受付期間中で、まだ投票していない質問だけを返すことを確かめる。
  #
  # 戻り値:: なし
  test "受付期間中でまだ投票していない質問だけを返す" do
    assert_equal [ questions(:lunch) ], Question.open_questions_for(voters(:alice).id).to_a
  end

  # 投票していない人には、受付期間中の質問をすべて返すことを確かめる。
  #
  # 戻り値:: なし
  test "投票していない人には受付期間中の質問をすべて返す" do
    assert_equal [ questions(:holiday), questions(:lunch) ].sort_by(&:id),
                 Question.open_questions_for(voters(:bob).id).order(:id).to_a
  end

  # 受付期間の始まりと終わりの時刻ちょうども受付期間に含むことを確かめる。
  #
  # 戻り値:: なし
  test "受付期間の始まりと終わりの時刻を含む" do
    question = questions(:lunch)

    assert_includes Question.open_questions_for(voters(:bob).id, now: question.start), question
    assert_includes Question.open_questions_for(voters(:bob).id, now: question.end), question
    assert_not_includes Question.open_questions_for(voters(:bob).id, now: question.end + 1.second), question
  end
end
