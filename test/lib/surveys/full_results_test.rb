require 'test_helper'

class FullResultsTest < ActiveSupport::TestCase
  test 'computes full results for survey with absolute and non-absolute questions' do
    survey = surveys(:three)
    results = Surveys::FullResults.call(survey)
    assert_kind_of Array, results
    assert_equal 2, results.size
    results.each do |res|
      assert_includes res, :question
      assert_includes res, :results
      assert_kind_of Hash, res[:results]
      assert_includes res[:results], :total_area
      assert_includes res[:results], :votes
      assert_includes res[:results], :yes
      assert_includes res[:results], :no
      assert_includes res[:results], :neutral
      assert_includes res[:results], :did_not_vote
    end
  end
end
