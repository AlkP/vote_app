# == Schema Information
#
# Table name: questions
#
#  id         :integer          not null, primary key
#  created_at :datetime         not null
#  name       :string
#  survey_id  :integer          not null
#  updated_at :datetime         not null
#  absolute   :boolean          default(FALSE), not null
#
# Indexes
#
#  index_questions_on_survey_id  (survey_id)
#

require 'test_helper'

class QuestionTest < ActiveSupport::TestCase
  setup do
    @question = questions(:one)
  end

  test 'should be valid' do
    assert @question.valid?
  end

  test 'belongs to survey' do
    assert_respond_to @question, :survey
    assert_not_nil @question.survey
  end

  test 'scope by_name' do
    assert_includes Question.by_name(@question.name), @question
  end
end
