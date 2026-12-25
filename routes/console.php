<?php
use Illuminate\Support\Facades\Schedule;
Schedule::command('billing:aggregate-daily')->dailyAt('01:00');
Schedule::command('billing:generate-invoices')->dailyAt('02:00');
