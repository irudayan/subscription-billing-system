<?php
namespace Tests\Feature;
use Tests\TestCase;
use Illuminate\Foundation\Testing\RefreshDatabase;
use App\Models\{Merchant,Customer,UsageEvent};
use App\Services\UsageAggregator;
class UsageAggregationTest extends TestCase {
    use RefreshDatabase;
    public function test_events_are_summed_into_daily_usage_once(): void {
        $merchant=Merchant::create(['name'=>'Tenant','slug'=>'tenant','api_key'=>'tenant-key','is_active'=>true]);
        $customer=Customer::create(['merchant_id'=>$merchant->id,'name'=>'Test Customer','email'=>'test@example.com']);
        foreach ([3,7,11] as $i=>$qty) UsageEvent::create(['merchant_id'=>$merchant->id,'customer_id'=>$customer->id,'idempotency_key'=>'evt-'.$i,'quantity'=>$qty,'occurred_at'=>'2026-12-01 10:00:00','event_date'=>'2026-12-01']);
        $aggregator=new UsageAggregator();
        $this->assertSame(3,$aggregator->aggregate(2));
        $this->assertSame(0,$aggregator->aggregate(2));
        $this->assertDatabaseHas('daily_usages',['merchant_id'=>$merchant->id,'customer_id'=>$customer->id,'usage_date'=>'2026-12-01','total_units'=>21]);
    }
}
