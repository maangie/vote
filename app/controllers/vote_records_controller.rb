class VoteRecordsController < ApplicationController
  before_action :set_vote_record, only: %i[ show edit update destroy ]

  # GET /vote_records or /vote_records.json
  def index
    @vote_records = VoteRecord.all
  end

  # GET /vote_records/1 or /vote_records/1.json
  def show
  end

  # GET /vote_records/new
  def new
    @vote_record = VoteRecord.new
  end

  # GET /vote_records/1/edit
  def edit
  end

  # POST /vote_records or /vote_records.json
  def create
    @vote_record = VoteRecord.new(vote_record_params)

    respond_to do |format|
      if @vote_record.save
        format.html { redirect_to @vote_record, notice: "Vote record was successfully created." }
        format.json { render :show, status: :created, location: @vote_record }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @vote_record.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /vote_records/1 or /vote_records/1.json
  def update
    respond_to do |format|
      if @vote_record.update(vote_record_params)
        format.html { redirect_to @vote_record, notice: "Vote record was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @vote_record }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @vote_record.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /vote_records/1 or /vote_records/1.json
  def destroy
    @vote_record.destroy!

    respond_to do |format|
      format.html { redirect_to vote_records_path, notice: "Vote record was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_vote_record
      @vote_record = VoteRecord.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def vote_record_params
      params.expect(vote_record: [ :voter_id, :question_id, :is_yes ])
    end
end
