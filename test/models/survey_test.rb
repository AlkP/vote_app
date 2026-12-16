# == Schema Information
#
# Table name: surveys
#
#  id          :integer          not null, primary key
#  name        :string
#  description :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

require 'test_helper'

class SurveyTest < ActiveSupport::TestCase
  setup do
    @survey = surveys(:one)
  end

  test 'should be valid' do
    assert @survey.valid?
  end

  test 'has many questions and deletes dependent' do
    question_count = @survey.questions.count
    assert question_count.positive?
    assert_difference('Question.count', -question_count) do
      @survey.destroy
    end
  end

  test 'full_results returns results structure' do
    results = @survey.full_results
    assert_kind_of Array, results
    assert results.any?
    first_res = results.first
    assert_includes first_res, :question
    assert_includes first_res, :results
  end

  test 'total_apartments_area_efficient calculates area correctly' do
    area = @survey.total_apartments_area_efficient
    assert_kind_of Numeric, area
    assert area >= 0
  end
end
