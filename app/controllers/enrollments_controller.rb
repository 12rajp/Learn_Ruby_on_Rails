class EnrollmentsController < ApplicationController
  before_action :authenticate_user!

  def new
    @enrollment = Enrollment.new
    @student = Student.find_by(id: params[:student_id])
  end

  def create
    @enrollment = Enrollment.new(enrollment_params)
    if @enrollment.save
      redirect_to students_path, notice: "Student enrolled successfully!"
    else
      redirect_to students_path, alert: "Enrollment failed or already exists."
    end
  end

  private

  def enrollment_params
    params.require(:enrollment).permit(:student_id, :course_id)
  end
end
