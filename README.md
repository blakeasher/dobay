<div align="center">
  <h1>TODO BAY</h1>
  <img width="150px" src="readme_assets/sea-life.png">
  <div>
    <a href="#about">About</a> •
    <a href="#exploring">Exploring</a> •
    <a href="#features">Features</a>
  </div>
  <p>
    Rails 7 • Ruby 3 • PostgreSQL • RSpec • Tailwind CSS • Hotwire
  </p>
</div>
<br/>

# About
Welcome to TODO BAY!

> TODO BAY helps team members dive into the team to-do list together. Admins create and assign tasks to team members, who can then update their tasks as they complete them. This progress can be shared with anyone, including others outside of the core team.

<br/>

<div align="center">
  <image width="500px" src="readme_assets/visitor_features/tasks/index.png">
</div>
<p>Additional screenshots:
  <a href="#admin-features">admin</a> /
  <a href="#member-features">member</a> /
  <a href="#user-features">user</a> /
  <a href="#visitor-features">visitor</a> features
</p>
<br/>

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
- Explore further! I had a lot of fun developing in the Hotwire stack, and would love to explore building more with the Hotwire stack, like modals and real-time updates over websockets.
- Add onboarding for users that were created by admins
- Add support for emails, so that password resets can be sent
- Refactor views with ViewComponents / partials to standardize and dry up design
- Refactor role differentiation (for example, with a gem like Pundit)
- More granular logging, similar to the "history" log Jira shows for a task
- Implement a UI similar to Waffle.io (a kan-ban style project management tool)
- Your ideas & feedback. Suggestions are welcome!

# Exploring
Local exploration requires having PostgreSQL set up and running, such as with brew:
```sh
# Install PostgreSQL
brew install postgresql@14
# Start PostgreSQL
brew services start postgresql
```

Then run these commands to check things out locally:
```sh
# Install dependencies
bundle install
# Run setup (including seeding users & tasks)
bin/setup
# Start the app in development mode
bin/dev
# Run tests
bundle exec rspec
```

Users and tasks are generated during the setup step, so that you can quickly explore this app in action locally.

To log in as a generated user, view the not-so-secret credentials in [db/seeds.rb](db/seeds.rb).

# Features
### Admin Features
Admins can create, update, and view tasks. Tasks are assigned to their creator by default. An admin can also select a different assignee for a new task before saving it, or update who it is assigned to later. When admins update a task, the assignee stays the same unless they select a different one.

Admins additonally get access to a user dashboard, where they can view, create, and update users.

This enables admins to update users who signed themselves up to be members (or admins), so that these new team members can complete tasks. This is a piece of the general new user flow, where team members add themselves via the sign up form, and then admins update them to be members when they join the team.

This also allows admins to add members with a valid, unique email that is not from a prohibited domain (gmail, hotmail, or yahoo). However, these admin-created-users currently will not be able to sign in. Until additional functionality is added, users that will be managing their own tasks should be added via the signup form instead.

<br/>
<div align="center">
  <h4>View tasks</h4>
  <image width="768px" src="readme_assets/admin_features/tasks/index.png">
  <h4>Add a task</h4>
  <image width="768px" src="readme_assets/admin_features/tasks/new.png">
  <image width="768px" src="readme_assets/admin_features/tasks/new/required-fields.png">
  <image width="768px" src="readme_assets/admin_features/tasks/new/assignee-dropdown.png">
  <image width="768px" src="readme_assets/admin_features/tasks/new/assignee-selected.png">
  <image width="768px" src="readme_assets/admin_features/tasks/index/task-created-for-member.png">
  <h4>Edit a task</h4>
  <image width="768px" src="readme_assets/admin_features/tasks/edit.png">
  <image width="768px" src="readme_assets/admin_features/tasks/index/task-updated.png">
  <h4>View a task</h4>
  <image width="768px" src="readme_assets/admin_features/tasks/show.png">
  <h4>View users</h4>
  <image width="768px" src="readme_assets/admin_features/users/index.png">
  <h4>Add a user</h4>
  <image width="768px" src="readme_assets/admin_features/users/new.png">
  <image width="768px" src="readme_assets/admin_features/users/new/required-fields.png">
  <image width="768px" src="readme_assets/admin_features/users/new/invalid-domain.png">
  <image width="768px" src="readme_assets/admin_features/users/new/role-dropdown.png">
  <image width="768px" src="readme_assets/admin_features/users/new/role-selected.png">
  <image width="768px" src="readme_assets/admin_features/users/index/member-added.png">
  <h4>Edit a user</h4>
  <image width="768px" src="readme_assets/admin_features/users/edit.png">
  <image width="768px" src="readme_assets/admin_features/users/index/member-updated.png">
</div>
<br/>

### Member Features
Members are assigned tasks by admins. Members can view and update tasks, including marking them as complete, re-assigning them, and re-wording them. When members update a task, the assignee stays the same unless they select a different one.

<br/>
<div align="center">
  <h4>View tasks</h4>
  <image width="768px" src="readme_assets/member_features/tasks/index.png">
  <h4>Edit a task</h4>
  <image width="768px" src="readme_assets/member_features/tasks/edit.png">
  <image width="768px" src="readme_assets/member_features/tasks/index/task-updated.png">
  <h4>View a task</h4>
  <image width="768px" src="readme_assets/member_features/tasks/show.png">
</div>
<br/>

### User Features
Users can only log in and view tasks until an admin grants them a member or admin role. Until then, they have the same views as a non-authenticated user, except for a banner with their role and email at the top of the page.

<br/>
<div align="center">
  <h4>View tasks</h4>
  <image width="768px" src="readme_assets/user_features/tasks/index.png">
  <h4>View a task</h4>
  <image width="768px" src="readme_assets/user_features/tasks/show.png">
</div>
<br/>

### Visitor Features
Any visitor can view tasks without authenticating.

Any visitor can also log in with valid credentials, or sign up with a valid, unique email that is not from a prohibited domain (gmail, hotmail, or yahoo), and a password longer than 10 characters.

Signing up will give them the default "user" role to start with, so that they can be verified as current team members by an admin first. This means that they will not be able to edit tasks until an admin assigns a member or admin role.

Upon signing up or logging in, all users are directed to the tasks index page.

<br/>
<div align="center">
  <h4>View tasks</h4>
  <image width="768px" src="readme_assets/visitor_features/tasks/index.png">
  <image width="768px" src="readme_assets/visitor_features/tasks/index/logged-out.png">
  <h4>View a task</h4>
  <image width="768px" src="readme_assets/visitor_features/tasks/show.png">
  <h4>Signup</h4>
  <image width="768px" src="readme_assets/visitor_features/signup.png">
  <image width="768px" src="readme_assets/visitor_features/signup/required-fields.png">
  <image width="768px" src="readme_assets/visitor_features/signup/invalid-domain.png">
  <image width="768px" src="readme_assets/visitor_features/signup/non-unique-email.png">
  <image width="768px" src="readme_assets/visitor_features/signup/mismatched-password-confirmation.png">
  <image width="768px" src="readme_assets/user_features/tasks/index/signed-up.png">
  <h4>Login</h4>
  <image width="768px" src="readme_assets/visitor_features/login.png">
  <image width="768px" src="readme_assets/visitor_features/login/invalid-credentials.png">
  <image width="768px" src="readme_assets/admin_features/tasks/index/logged-in.png">
</div>
<br/>
