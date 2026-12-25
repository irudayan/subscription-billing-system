<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>{{ $merchant->name }} Dashboard</title>

    <style>
        body {
            font-family: Arial;
            background: #f3f4f6;
            color: #1f2937;
            margin: 0;
            padding: 30px;
        }

        .wrap {
            max-width: 1100px;
            margin: auto;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }
    </style>
</head>
<body>
    <div class="wrap">
        <h1>Merchant Dashboard — {{ $merchant->name }}</h1>

        <div class="cards">
            <div class="card">
                <small>Projected overage revenue</small>

                <div class="value">
                    ₹{{ number_format($data['projected_overage_revenue'], 2) }}
                </div>
            </div>
        </div>
    </div>
</body>
</html>