# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)


# Safe to run repeatedly: only creates what is missing.
%w(Action Comedy Drama Horror Romance).each do |name|
  Category.find_or_create_by!(name: name)
end

# Local login only. Sign-up cannot create admins, and only admins can add movies.
if Rails.env.development?
  User.find_or_create_by!(email: 'admin@example.com') do |user|
    user.password = 'password'
    user.admin = true
  end
end
