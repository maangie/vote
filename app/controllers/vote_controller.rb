# 投票者がログインし、受付期間中の質問に投票するまでの流れを扱うコントローラ。
class VoteController < ApplicationController
  # GET /vote
  # ログインフォームを表示する。
  #
  # 戻り値:: なし
  def index
  end

  # GET・POST /vote/list
  # ユーザ名とパスワードを確かめ、まだ投票していない受付期間中の質問を表示する。
  # 合わなければログインフォームを表示し直す。
  #
  # 戻り値:: なし
  def list
    @uname = params[:username]
    voter = @uname && Voter.authenticate(@uname, params[:pword])

    if voter
      @questions = Question.open_questions_for(voter.id).order(:end)
    else
      render :index, status: (request.post? ? :unprocessable_content : :ok)
    end
  end

  # POST /vote/record_votes
  # 投票を記録する。投票者が見つからなければログインフォームに戻す。
  #
  # 戻り値:: なし
  def record_votes
    uname = params[:username]
    voter = Voter.find_by(username: uname.to_s)
    unless voter
      flash.now[:login_error] = "User id #{uname} no longer valid - please log back in."
      render :index, status: :unprocessable_content
      return
    end

    VoteRecord.record_votes params[:question], voter
  end
end
