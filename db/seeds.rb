# frozen_string_literal: true

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Creating teachers..."
teachers_data = [
  { name: "Dr. Sarah Johnson", email: "sarah.johnson@school.edu" },
  { name: "Prof. Michael Chen", email: "michael.chen@school.edu" }
]
teachers_data.each do |teacher_attrs|
  Teacher.find_or_create_by!(email: teacher_attrs[:email], name: teacher_attrs[:name])
end

puts "Creating subjects..."
subjects_data = [
  { name: "Mathematics", description: "Algebra and Calculus" },
  { name: "Computer Science", description: "Programming and algorithms" }
]
subjects_data.each do |subject_attrs|
  Subject.find_or_create_by!(name: subject_attrs[:name], description: subject_attrs[:description])
end

puts "Creating classrooms..."
classrooms_data = [
  { name: "Room 101", building: "Science Building" },
  { name: "Lab A", building: "Computer Lab" }
]
classrooms_data.each do |classroom_attrs|
  Classroom.find_or_create_by!(name: classroom_attrs[:name], building: classroom_attrs[:building])
end

puts "Creating students..."
students_data = [
  { name: "Andrew Doe", email: "andrew.nashkolniy+student@gmail.com" },
  { name: "John Doe", email: "john.doe@student.edu" }
]
students_data.each do |student_attrs|
  Student.find_or_create_by!(email: student_attrs[:email], name: student_attrs[:name])
end

puts "Creating sections..."
sections_data = [
  {
    teacher: Teacher.first,
    subject: Subject.first,
    classroom: Classroom.first,
    day_of_week: "Monday",
    start_time: "09:00",
    end_time: "10:30"
  },
  {
    teacher: Teacher.last,
    subject: Subject.last,
    classroom: Classroom.last,
    day_of_week: "Tuesday",
    start_time: "10:00",
    end_time: "11:30"
  }
]
sections_data.each do |section_attrs|
  Section.find_or_create_by!(
    teacher: section_attrs[:teacher],
    subject: section_attrs[:subject],
    classroom: section_attrs[:classroom],
    day_of_week: section_attrs[:day_of_week],
    start_time: section_attrs[:start_time],
    end_time: section_attrs[:end_time]
  )
end

puts "Creating student schedules..."
schedule_data = [
  { student: Student.first, section: Section.first },
  { student: Student.last, section: Section.last }
]
schedule_data.each do |schedule_attrs|
  Schedule.find_or_create_by!(student: schedule_attrs[:student], section: schedule_attrs[:section])
end
