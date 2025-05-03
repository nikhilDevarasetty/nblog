# Lorem Ipsum - nikhil => like, comment by akhil and abdul
Action.create(
  action_type: :like,
  sub_id: User.find_by_email('akhil@nblogs.com'),
  obj_id: Story.find_by_title('Lorem Ipsum - nikhil'),
)

akhil_review = Action.create(
  action_type: :review,
  sub_id: User.find_by_email('akhil@nblogs.com'),
  obj_id: Story.find_by_title('Lorem Ipsum - nikhil'),
  review_text: 'Lorem Ipsum Lorem Ipsum Lorem Ipsum',
)

Action.create(
  action_type: :review,
  sub_id: User.find_by_email('abdul@nblogs.com'),
  obj_id: akhil_review,
  review_text: 'Lorem Ipsum Lorem Ipsum Lorem Ipsum',
)
