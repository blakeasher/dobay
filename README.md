<p align="center">
  <div align="center">
    <h1>TODO BAY</h1>
    <img width="150px" src="readme_assets/sea-life.png">
  </div>
  <p align="center">
    <a href="#about">About</a>
    •
    <a href="#screenshots">Screenshots</a>
    •
    <a href="#exploring">Exploring</a>
  </p>
  <p align="center">
    Rails 7 • Ruby 3 • PostgreSQL • RSpec • Tailwind CSS • Hotwire
  </p>
</p>
<br/>

# About
Welcome to TODO BAY!

> TODO BAY helps team members dive into the team to-do list together, better. Admins create and assign tasks to team members, who can then update their tasks as they complete them. This progress can be shared with anyone, including others outside of the core team.

<br/>
<div align="center">
  <image width="500px" src="readme_assets/tasks-as-a-new-user.png">
</div>
<br/>

### Goals
The current goal is to build these features for the user and task management portion of the application:

- [x] The ability to create new users
    - [x] first and last name is optional
    - [x] must have a valid, unique email from an allowed domain
- [x] The ability to view an index of users
    - [x] display a fullname or the just couple letters of email if not a full name
- [x] The ability to update, assign, and complete tasks
   - [x] can be assigned to a user
   - [x] completeable
   - [x] the default view after sign on
- [x] The ability to view tasks
   - [x] include Description, Date Created, Assignee, Completed Status
- [x] Differentiated task management
   - [x] Admins can create, update, & assign tasks
   - [x] Teammates can mark a task as completed if assigned to them
   - [x] Visitors can view tasks without being logged in

### User roles
- Only admins have the power to fully create and update tasks, and only admins can create and update users. The initial ticket assignee will be the ticket author (similar to Jira tickets).
- Members can complete tasks that are assigned to them.
- Users that are not team members yet can sign up and log in (but otherwise they currently have same view as a non-authenticated user)
- Anyone can view the task index

### Questions & Assumptions
- I assumed only one assignee per task for this implementation
- In general, I made assumptions about which roles we would like to grant access to what outside of the spec
- Should we allow members to update task fields for their assigned tasks other than completion status? What about updating tasks for other assignees?
- For restricting email domains, could we reduce complexity by only allowing one particular domain?

### Future goals & ideas
- Explore further! I had a lot of fun developing in the Hotwire stack, and would love to explore building more features with the Hotwire stack, like modals and real-time updates over websockets.
- Either a drop down or fuzzy search for team members by email or name to add assign tasks to them
- Add onboarding for users that were created by admins
- Add support for emails, so that password resets can be sent
- Refactor views with ViewComponents / partials to standardize and dry up design
- Refactor role differentiation (for example, with a gem like Pundit)
- More granular logging, similar to the "history" log Jira shows for a task
- Implement a UI similar to Waffle.io (a kan-ban style project management tool)
- Your ideas & feedback. Suggestions are welcome!

# Exploring
Run these commands to check things out locally:
```sh
# ---[ Local development setup ]---

# Install dependencies
bundle install
# Set up the database (including seeding users & tasks)
bundle exec rails db:setup

# Run it locally
bin/dev

# Test it
bundle exec rspec
```

Users and tasks are generated during the `rails db:setup` step, so that you can quickly explore
this app in action locally.

To log in as a generated user, view the not-so-secret credentials in [db/seeds.rb](db/seeds.rb).

# Screenshots
<div align="center">
  <image width="500px" src="readme_assets/users-index.png">
  <image width="500px" src="readme_assets/user-form.png">
  <image width="500px" src="readme_assets/tasks-index.png">s
  <image width="500px" src="readme_assets/tasks-as-an-admin.png">s
  <image width="500px" src="readme_assets/task-form.png">s
</div>
