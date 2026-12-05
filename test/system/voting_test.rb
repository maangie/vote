require "application_system_test_case"

# ブラウザでログインして投票するまでの流れを確かめるテスト。
class VotingTest < ApplicationSystemTestCase
  # ログインして投票すると、お礼のページが出て、戻るとその質問は一覧から消えることを確かめる。
  #
  # 戻り値:: なし
  test "ログインして投票すると、その質問は一覧から消える" do
    visit vote_url
    fill_in "username", with: "bob"
    fill_in "pword", with: "bob-password"
    click_on "Login"

    assert_text "Please Place Your Vote"
    assert_selector "li", count: 2
    select "Yes", from: "question[#{questions(:lunch).id}]"
    click_on "Place Vote(s)"

    assert_selector "h2", text: "Thanks!"
    assert VoteRecord.find_by!(voter: voters(:bob), question: questions(:lunch)).is_yes

    click_on "here"
    fill_in "username", with: "bob"
    fill_in "pword", with: "bob-password"
    click_on "Login"

    assert_selector "li", count: 1
    assert_no_text questions(:lunch).body
  end

  # パスワードが違うと、ログインフォームのままになることを確かめる。
  #
  # 戻り値:: なし
  test "パスワードが違うとログインフォームのまま" do
    visit vote_url
    fill_in "username", with: "bob"
    fill_in "pword", with: "wrong-password"
    click_on "Login"

    assert_text "Enter your user id and password to vote"
    assert_no_text "Please Place Your Vote"
  end
end
