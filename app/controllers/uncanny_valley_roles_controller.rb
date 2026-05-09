class UncannyValleyRolesController < ApplicationController
  before_action :set_uncanny_valley_role, only: %i[ show edit update destroy ]

  # GET /uncanny_valley_roles or /uncanny_valley_roles.json
  def index
    @uncanny_valley_roles = UncannyValleyRole.all
  end

  # GET /uncanny_valley_roles/1 or /uncanny_valley_roles/1.json
  def show
  end

  # GET /uncanny_valley_roles/new
  def new
    @uncanny_valley_role = UncannyValleyRole.new
  end

  # GET /uncanny_valley_roles/1/edit
  def edit
  end

  # POST /uncanny_valley_roles or /uncanny_valley_roles.json
  def create
    @uncanny_valley_role = UncannyValleyRole.new(uncanny_valley_role_params)

    respond_to do |format|
      if @uncanny_valley_role.save
        format.html { redirect_to @uncanny_valley_role, notice: "Uncanny valley role was successfully created." }
        format.json { render :show, status: :created, location: @uncanny_valley_role }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @uncanny_valley_role.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /uncanny_valley_roles/1 or /uncanny_valley_roles/1.json
  def update
    respond_to do |format|
      if @uncanny_valley_role.update(uncanny_valley_role_params)
        format.html { redirect_to @uncanny_valley_role, notice: "Uncanny valley role was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @uncanny_valley_role }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @uncanny_valley_role.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /uncanny_valley_roles/1 or /uncanny_valley_roles/1.json
  def destroy
    @uncanny_valley_role.destroy!

    respond_to do |format|
      format.html { redirect_to uncanny_valley_roles_path, notice: "Uncanny valley role was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_uncanny_valley_role
      @uncanny_valley_role = UncannyValleyRole.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def uncanny_valley_role_params
      params.expect(uncanny_valley_role: [ :role_sur_scene, :action_physique, :intention_utilisateur ])
    end
end
