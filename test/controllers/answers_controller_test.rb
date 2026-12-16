require 'test_helper'

class AnswersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @survey = surveys(:one)
    @apartment = apartments(:one)
    @question = questions(:one)
  end

  test 'should get edit' do
    get survey_answers_url(@survey)
    assert_response :success
  end

  test 'should update answers batch' do
    key = "#{@apartment.id}_#{@question.id}"
    patch survey_answers_url(@survey), params: { answers: { key => 'yes' } }
    assert_redirected_to survey_answers_url(@survey)
    follow_redirect!
    assert_response :success

    answer = Answer.find_by(apartment: @apartment, question: @question)
    assert_not_nil answer
    assert answer.yes?
  end

  test 'should destroy answer when blank vote submitted' do
    answer = Answer.find_or_create_by!(apartment: @apartment, question: @question, vote: :yes)

    key = "#{@apartment.id}_#{@question.id}"
    assert_difference('Answer.count', -1) do
      patch survey_answers_url(@survey), params: { answers: { key => '' } }
    end
    assert_redirected_to survey_answers_url(@survey)
  end
end
