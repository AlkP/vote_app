# == Schema Information
#
# Table name: apartments
#
#  id                  :integer          not null, primary key
#  area                :float
#  created_at          :datetime         not null
#  fragmented          :boolean          default(FALSE), not null
#  name                :string
#  number              :string           not null
#  parent_apartment_id :integer
#  prefix              :string
#  updated_at          :datetime         not null
#
# Indexes
#
#  index_apartments_on_number               (number)
#  index_apartments_on_parent_apartment_id  (parent_apartment_id)
#

require 'test_helper'

class ApartmentTest < ActiveSupport::TestCase
  setup do
    @apartment = apartments(:one)
    @fragmented = apartments(:fragmented_main)
  end

  test 'should be valid' do
    assert @apartment.valid?
  end

  test 'requires number' do
    @apartment.number = nil
    assert_not @apartment.valid?
    assert_not_empty @apartment.errors[:number]
  end

  test '.full_area and .full_votes' do
    expected_area = 45.5 + 52.3 + 38.7 + 60.0 + 50.0 + 40.0
    assert_equal expected_area, Apartment.full_area
    assert_equal 6, Apartment.full_votes
  end

  test 'area_mismatch? and area_difference for fragmented apartments' do
    assert @fragmented.fragmented?
    assert_not @fragmented.area_mismatch?
    assert_equal 0.0, @fragmented.area_difference

    child = apartments(:fragmented_child_one)
    child.update!(area: 70.0)
    assert @fragmented.area_mismatch?
    assert_equal(-10.0, @fragmented.area_difference)
  end

  test 'scopes' do
    assert_includes Apartment.by_fragmented(true), @fragmented
    assert_includes Apartment.by_number('101'), @apartment
    assert_includes Apartment.by_prefix('FL'), @apartment
  end
end
