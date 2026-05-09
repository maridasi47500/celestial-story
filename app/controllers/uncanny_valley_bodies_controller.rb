class UncannyValleyBodiesController < ApplicationController
  before_action :set_uncanny_valley_body, only: %i[ show edit update destroy ]

  # GET /uncanny_valley_bodies or /uncanny_valley_bodies.json
  def index
    @uncanny_valley_bodies = UncannyValleyBody.all
  end

  # GET /uncanny_valley_bodies/1 or /uncanny_valley_bodies/1.json
  def show
  end

  # GET /uncanny_valley_bodies/new
  def new
    @uncanny_valley_body = UncannyValleyBody.new
  end

  # GET /uncanny_valley_bodies/1/edit
  def edit
  end

  # POST /uncanny_valley_bodies or /uncanny_valley_bodies.json
  def create
    @uncanny_valley_body = UncannyValleyBody.new(uncanny_valley_body_params)

    respond_to do |format|
      if @uncanny_valley_body.save
        format.html { redirect_to @uncanny_valley_body, notice: "Uncanny valley body was successfully created." }
        format.json { render :show, status: :created, location: @uncanny_valley_body }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @uncanny_valley_body.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /uncanny_valley_bodies/1 or /uncanny_valley_bodies/1.json
  def update
    respond_to do |format|
      if @uncanny_valley_body.update(uncanny_valley_body_params)
        format.html { redirect_to @uncanny_valley_body, notice: "Uncanny valley body was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @uncanny_valley_body }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @uncanny_valley_body.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /uncanny_valley_bodies/1 or /uncanny_valley_bodies/1.json
  def destroy
    @uncanny_valley_body.destroy!

    respond_to do |format|
      format.html { redirect_to uncanny_valley_bodies_path, notice: "Uncanny valley body was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_uncanny_valley_body
      @uncanny_valley_body = UncannyValleyBody.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def uncanny_valley_body_params
      params.expect(uncanny_valley_body: [ :corps_simule, :rate, :revendication ])
    end
end
