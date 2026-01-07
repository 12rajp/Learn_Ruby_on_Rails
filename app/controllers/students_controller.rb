class StudentsController < ApplicationController
  before_action :set_student, only: [:show, :edit, :update, :destroy]
before_action :authenticate_user!
  # GET /students
  def index
    @students = Student.all
  end

  # GET /students/:id
  def show
    # @student is already set by before_action
  end

  # GET /students/new
  def new
    @student = Student.new
  end

  # GET /students/:id/edit
  def edit
    # @student is already set by before_action
  end

  # POST /students
  def create
    @student = Student.new(student_params)
    if @student.save
      redirect_to students_path, notice: "Student created successfully!"
    else
      render :new
    end
  end

  # PATCH/PUT /students/:id
  def update
    if @student.update(student_params)
      redirect_to students_path, notice: "Student updated successfully!"
    else
      render :edit
    end
  end

  # DELETE /students/:id
  def destroy
    @student.destroy
    redirect_to students_path, notice: "Student deleted successfully!"
  end

  private

  # Use callbacks to share common setup between actions
  def set_student
    @student = Student.find(params[:id])
  end

  # Only allow trusted parameters
  def student_params
    params.require(:student).permit(:name, :age)
  end
end
