class VotersController < ApplicationController
  before_action :set_voter, only: %i[ show edit update destroy ]

  # GET /voters or /voters.json
  def index
    @voters = Voter.all
  end

  # GET /voters/1 or /voters/1.json
  def show
  end

  # GET /voters/new
  def new
    @voter = Voter.new
  end

  # GET /voters/1/edit
  def edit
  end

  # POST /voters or /voters.json
  def create
    @voter = Voter.new(voter_params)

    respond_to do |format|
      if @voter.save
        format.html { redirect_to @voter, notice: "Voter was successfully created." }
        format.json { render :show, status: :created, location: @voter }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @voter.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /voters/1 or /voters/1.json
  def update
    respond_to do |format|
      if @voter.update(voter_params)
        format.html { redirect_to @voter, notice: "Voter was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @voter }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @voter.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /voters/1 or /voters/1.json
  def destroy
    @voter.destroy!

    respond_to do |format|
      format.html { redirect_to voters_path, notice: "Voter was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_voter
      @voter = Voter.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def voter_params
      params.expect(voter: [ :username, :password ])
    end
end
