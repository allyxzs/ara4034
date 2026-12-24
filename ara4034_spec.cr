require "spec"
require "../src/ara4034"

describe Ara4034 do
  it "identifies itself in three languages" do
    Ara4034.summary("en").should contain("ARA 4034")
    Ara4034.summary("pt").should contain("ARA 4034")
    Ara4034.summary("es").should contain("ARA 4034")
  end

  it "has celebration ideas in EN, PT and ES" do
    Ara4034::IDEAS.size.should eq(4)
    Ara4034::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4034.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4034::Task.new("a", true), Ara4034::Task.new("b")]
    Ara4034.tasks_done(tasks).should eq(1)
    guests = [Ara4034::Guest.new("Ana", 1, true), Ara4034::Guest.new("Bob", 2)]
    Ara4034.confirmed_count(guests).should eq(1)
    Ara4034.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4034.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4034::Moment.new("20:00", "toast"), Ara4034::Moment.new("19:00", "arrival")]
    Ara4034.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4034.search_ideas("", "en").size.should eq(4)
    Ara4034.privacy_note("en").should contain("device")
    Ara4034.privacy_note("pt").should contain("aparelho")
    Ara4034.privacy_note("es").should contain("dispositivo")
  end
end
