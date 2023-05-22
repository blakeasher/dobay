password = 'password123'
coffees = %w[latte mocha espresso cappuccino cortado macchiato affogato]

raise "Unsupported environment for seeds: #{Rails.env}" unless Rails.env.development?

ActiveRecord::Base.transaction do
  Task.destroy_all
  User.destroy_all

  # Create 3 users for each role
  3.times do |x|
    User.roles.keys.each do |role|
      num = x + 1

      User.create!(
        email: "#{role}#{num}@example.com",
        first_name: Faker::Name.first_name,
        last_name: Faker::Name.last_name,
        role: role,
        password: password
      )
    end
  end

  admin_ids = User.where(role: :admin).pluck(:id)
  member_ids = User.where(role: :member).pluck(:id)

  # Admins create x tasks, randomly assigned to members
  admin_ids.each do |admin_id|
    rand(1..5).times do
      coffee_count = rand(1..10)
      title = "Get #{coffee_count} #{coffees.sample.pluralize(coffee_count)}"
      member_id = member_ids.sample
      completed_at = rand(1..3).even? ? Time.now : nil

      Task.create!(
        title: title,
        assignee_id: member_id,
        author_id: admin_id,
        completed_at: completed_at
      )
    end
  end
end

user_total = User.count
task_total = Task.count
user_list = User.order(role: :desc, email: :asc).pluck(:email, :role).map do |user|
  "    #{user[0]}   (#{user[1]})"
end.join("\n")

puts <<-MSG
  \nGenerated:
  #{user_total} #{'user'.pluralize(user_total)}
  #{task_total} #{'task'.pluralize(task_total)}

  To demo this app, you may log in with
  the password:\n\n    #{password}

  as any of these users:\n\n#{user_list}
MSG
