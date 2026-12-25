<?php
namespace Tests\Unit;
use Tests\TestCase; use App\Services\BillingCalculator; use Carbon\CarbonImmutable;
class BillingCalculatorTest extends TestCase {
 public function test_full_cycle_with_overage():void{$r=(new BillingCalculator)->calculate(100,100,0.5,130,CarbonImmutable::parse('2026-01-01'),CarbonImmutable::parse('2026-01-31'),CarbonImmutable::parse('2026-01-01'));$this->assertSame(100.0,$r['base_amount']);$this->assertSame(30,$r['overage_units']);$this->assertSame(15.0,$r['overage_amount']);$this->assertSame(115.0,$r['total_amount']);}
 public function test_mid_cycle_start_prorates_base_and_allowance():void{$r=(new BillingCalculator)->calculate(310,310,1,200,CarbonImmutable::parse('2026-01-01'),CarbonImmutable::parse('2026-01-31'),CarbonImmutable::parse('2026-01-16'));$this->assertEqualsWithDelta(0.516129,$r['proration_factor'],0.00001);$this->assertSame(160.0,$r['base_amount']);$this->assertSame(160,$r['included_units']);$this->assertSame(40,$r['overage_units']);$this->assertSame(200.0,$r['total_amount']);}
 public function test_no_overage_when_usage_is_within_allowance():void{$r=(new BillingCalculator)->calculate(50,100,2,80,CarbonImmutable::parse('2026-01-01'),CarbonImmutable::parse('2026-01-31'),CarbonImmutable::parse('2026-01-01'));$this->assertSame(0,$r['overage_units']);$this->assertSame(50.0,$r['total_amount']);}
}
