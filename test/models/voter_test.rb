require "test_helper"

# Voter のテスト。
class VoterTest < ActiveSupport::TestCase
  # ユーザ名とパスワードが合えば投票者を返し、合わなければ nil を返すことを確かめる。
  #
  # 戻り値:: なし
  test "ユーザ名とパスワードで認証する" do
    assert_equal voters(:alice), Voter.authenticate("alice", "alice-password")
    assert_nil Voter.authenticate("alice", "wrong-password")
    assert_nil Voter.authenticate("alice", nil)
    assert_nil Voter.authenticate("nobody", "alice-password")
  end

  # パスワードが空の投票者は、空のパスワードでもログインできないことを確かめる。
  #
  # 戻り値:: なし
  test "パスワードが空の投票者は認証しない" do
    Voter.create!(username: "carol", password: "")

    assert_nil Voter.authenticate("carol", "")
  end
end
