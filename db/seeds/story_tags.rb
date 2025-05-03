StoryTag.create!(
  story: Story.find_by_title('Lorem Ipsum - nikhil'),
  tag: Tag.find_by_name('storytelling'),
)

StoryTag.create!(
  story: Story.find_by_title('Lorem Ipsum - akhil'),
  tag: Tag.find_by_name('script'),
)

StoryTag.create!(
  story: Story.find_by_title('Lorem Ipsum - abdul'),
  tag: Tag.find_by_name('comedy'),
)
