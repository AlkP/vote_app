# == Schema Information
#
# Table name: answers
#
#  id           :integer          not null, primary key
#  vote         :integer          not null
#  apartment_id :integer          not null
#  question_id  :integer          not null
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
# Indexes
#
#  index_answers_on_apartment_id                  (apartment_id)
#  index_answers_on_apartment_id_and_question_id  (apartment_id,question_id) UNIQUE
#  index_answers_on_question_id                   (question_id)
#

require 'test_helper'

class AnswerTest < ActiveSupport::TestCase
  setup do
    @answer = answers(:answer_one_survey_one)
  end

  test 'should be valid' do
    assert @answer.valid?
  end

  test 'requires vote' do
    @answer.vote = nil
    assert_not @answer.valid?
    assert_not_empty @answer.errors[:vote]
  end

  test 'requires unique apartment and question combination' do
    duplicate_answer = Answer.new(
      apartment: @answer.apartment,
      question: @answer.question,
      vote: :no
    )
    assert_not duplicate_answer.valid?
    assert_not_empty duplicate_answer.errors[:apartment_id]
  end

  test 'vote enum values' do
    assert @answer.yes?
    @answer.vote = :no
    assert @answer.no?
    @answer.vote = :neutral
    assert @answer.neutral?
  end
end
