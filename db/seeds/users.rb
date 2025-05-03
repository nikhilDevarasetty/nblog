# admin user
User.create!(
  email: 'admin@nblogs.com',
  password: 'nblogs@123',
  first_name: 'Admin',
)

# normal users
User.create!(
  email: 'nikhil@nblogs.com',
  password: 'nblogs@123',
  first_name: 'Nikhil',
  last_name: 'Devarasetty',
)

User.create!(
  email: 'akhil@nblogs.com',
  password: 'nblogs@123',
  first_name: 'akhil',
  last_name: 'Devarasetty',
)

User.create!(
  email: 'abdul@nblogs.com',
  password: 'nblogs@123',
  first_name: 'abdul',
  last_name: 'Devarasetty',
)
