require "test_helper"

# 投票の流れ (ログイン → 質問の一覧 → 投票) のテスト。
class VoteControllerTest < ActionDispatch::IntegrationTest
  # ログインフォームが表示されることを確かめる。
  #
  # 戻り値:: なし
  test "ログインフォームを表示する" do
    get vote_url

    assert_response :success
    assert_select "title", "Vote | Voting Registration"
    assert_select "form[action=?]", vote_list_path do
      assert_select "input[name=username]"
      assert_select "input[name=pword][type=password]"
    end
  end

  # ログインすると、まだ投票していない受付期間中の質問だけが並ぶことを確かめる。
  #
  # 戻り値:: なし
  test "ログインするとまだ投票していない質問を表示する" do
    post vote_list_url, params: { username: "alice", pword: "alice-password" }

    assert_response :success
    assert_select "title", "Vote | Question List"
    assert_select "input[type=hidden][name=username][value=alice]"
    assert_select "li", count: 1
    assert_select "li", /お昼はカレーにしますか\?/
    assert_select "select[name=?] option", "question[#{questions(:lunch).id}]", 4
  end

  # パスワードが違うとログインフォームを表示し直すことを確かめる。
  #
  # 戻り値:: なし
  test "パスワードが違うとログインフォームに戻す" do
    post vote_list_url, params: { username: "alice", pword: "wrong-password" }

    assert_response :unprocessable_content
    assert_select "input[name=username][value=alice]"
    assert_select "li", 0
  end

  # 投票すると票が記録され、お礼のページを表示することを確かめる。
  #
  # 戻り値:: なし
  test "投票すると票を記録する" do
    lunch = questions(:lunch)

    assert_difference -> { VoteRecord.count }, 1 do
      post vote_record_votes_url, params: { username: "bob", question: { lunch.id => "no" } }
    end

    assert_response :success
    assert_select "h2", "Thanks!"
    assert_select "a[href=?]", vote_path
    assert_equal false, VoteRecord.find_by!(voter: voters(:bob), question: lunch).is_yes
  end

  # 投票者が見つからなければ、記録せずにログインフォームに戻すことを確かめる。
  #
  # 戻り値:: なし
  test "投票者が見つからなければログインフォームに戻す" do
    assert_no_difference -> { VoteRecord.count } do
      post vote_record_votes_url, params: { username: "nobody", question: { questions(:lunch).id => "yes" } }
    end

    assert_response :unprocessable_content
    assert_select "#login_error", "User id nobody no longer valid - please log back in."
  end
end
