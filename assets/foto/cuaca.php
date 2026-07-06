<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET");

// =============================================
// API Cuaca - OpenWeatherMap
// =============================================
$API_KEY = "ede8253c0c8116d8045e84685b046a51";

$city = isset($_GET['city']) ? trim($_GET['city']) : "Jakarta";
$lat  = isset($_GET['lat'])  ? floatval($_GET['lat'])  : null;
$lon  = isset($_GET['lon'])  ? floatval($_GET['lon'])  : null;

if ($lat !== null && $lon !== null) {
    $url = "https://api.openweathermap.org/data/2.5/weather"
         . "?lat={$lat}&lon={$lon}"
         . "&appid={$API_KEY}&units=metric&lang=id";
} else {
    $url = "https://api.openweathermap.org/data/2.5/weather"
         . "?q=" . urlencode($city)
         . "&appid={$API_KEY}&units=metric&lang=id";
}

$ch = curl_init();
curl_setopt($ch, CURLOPT_URL, $url);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_TIMEOUT, 10);
curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
$response = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
$error    = curl_error($ch);
curl_close($ch);

if ($error) {
    echo json_encode(["status" => "error", "message" => "Gagal menghubungi server: " . $error]);
    exit;
}

$data = json_decode($response, true);

if ($httpCode !== 200 || !isset($data['main'])) {
    $msg = isset($data['message']) ? $data['message'] : "Kota tidak ditemukan";
    echo json_encode(["status" => "error", "message" => $msg]);
    exit;
}

// Emoji berdasarkan kode ikon OpenWeatherMap
function getEmoji(string $icon): string {
    $map = [
        '01' => '☀️', '02' => '⛅', '03' => '☁️', '04' => '☁️',
        '09' => '🌧️', '10' => '🌦️', '11' => '⛈️',
        '13' => '🌨️', '50' => '🌫️',
    ];
    $prefix = substr($icon, 0, 2);
    return $map[$prefix] ?? '🌤️';
}

$icon = $data['weather'][0]['icon'];

echo json_encode([
    "status" => "success",
    "data" => [
        "kota"            => $data['name'] . ", " . $data['sys']['country'],
        "suhu"            => round($data['main']['temp']),
        "suhu_min"        => round($data['main']['temp_min']),
        "suhu_max"        => round($data['main']['temp_max']),
        "terasa_seperti"  => round($data['main']['feels_like']),
        "kelembaban"      => $data['main']['humidity'],
        "deskripsi"       => ucfirst($data['weather'][0]['description']),
        "emoji"           => getEmoji($icon),
        "ikon_url"        => "https://openweathermap.org/img/wn/{$icon}@2x.png",
        "kecepatan_angin" => round($data['wind']['speed'], 1),
        "visibilitas"     => isset($data['visibility']) ? round($data['visibility'] / 1000, 1) : 0,
        "tekanan"         => $data['main']['pressure'],
        "uv_index"        => 0,
    ]
], JSON_UNESCAPED_UNICODE);
?>