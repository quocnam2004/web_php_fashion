@extends('frontend.layouts.master')

@section('title','TEAM 7 || About Us')

@section('main-content')

<!-- Breadcrumbs -->
<div class="breadcrumbs">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <div class="bread-inner">
                    <ul class="bread-list">
                        <li><a href="{{route('home')}}">Home<i class="ti-arrow-right"></i></a></li>
                        <li class="active"><a href="#">About Us</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- End Breadcrumbs -->

<!-- About Us -->
<section class="about-us section">
    <div class="container">
        <div class="row">
            <div class="col-lg-6 col-12">
                <div class="about-content">
                    @php
                        $settings = \App\Models\Settings::first();
                    @endphp
                    <h3>Welcome To <span>TEAM 7</span></h3>
                    <p>{{ $settings->description ?? '' }}</p>
                    <div class="button">
                        <a href="{{route('blog')}}" class="btn">Our Blog</a>
                        <a href="{{route('contact')}}" class="btn primary">Contact Us</a>
                    </div>
                </div>
            </div>
            <div class="col-lg-6 col-12">
                <div class="about-img overlay">
                    <img src="{{ $settings->photo }}" alt="About Us">
                </div>
            </div>
        </div>
    </div>
</section>
<!-- End About Us -->

<!-- Google Map Section -->
<section class="map-section section">
    <div class="container">
        <h3 class="text-center mb-4">Our Locations</h3>
        <div id="map" style="width: 100%; height: 900px;"></div>
    </div>
    <br>
    <div class="text-center mb-4">
        <input type="text" id="user-address" class="form-control w-50 d-inline-block" placeholder="Nhập địa chỉ (ví dụ: Quận 1)">
        <button onclick="findNearestStore()" class="btn btn-primary mt-2">Tìm cửa hàng gần nhất</button>
    </div>

</section>

<script>
    function initMap() {
    const map = new google.maps.Map(document.getElementById("map"), {
        zoom: 13,
        center: { lat: 10.7758, lng: 106.7004 },
        mapTypeControl: true,
        mapTypeId: google.maps.MapTypeId.ROADMAP
    });

    const storeLocations = [
        {
            name: "ĐH Công Thương Store",
            position: { lat: 10.8222, lng: 106.6865 },
            marker: null
        },
        {
            name: "ĐH CT 1 Store",
            position: { lat: 10.7722, lng: 106.6570 },
            marker: null
        },
        {
            name: "Quận 1 Store",
            position: { lat: 10.7758, lng: 106.7004 },
            marker: null
        },
        {
            name: "Quận 3 Store",
            position: { lat: 10.7840, lng: 106.6822 },
            marker: null
        },
        {
            name: "Thủ Đức Store",
            position: { lat: 10.8510, lng: 106.7580 },
            marker: null
        }
    ];

    storeLocations.forEach(store => {
        store.marker = new google.maps.Marker({
            position: store.position,
            map,
            title: store.name,
            icon: "http://maps.google.com/mapfiles/ms/icons/red-dot.png"
        });
    });

    window.findNearestStore = function () {
    const input = document.getElementById("user-address").value.trim().toLowerCase();
    const addressMap = {
        "quận 1": { lat: 10.7758, lng: 106.7004 },
        "quận 3": { lat: 10.7840, lng: 106.6822 },
        "thủ đức": { lat: 10.8510, lng: 106.7580 },
        "đh công thương": { lat: 10.8222, lng: 106.6865 },
        "đh bách khoa": { lat: 10.7722, lng: 106.6570 }
    };

    const userLocation = addressMap[input];

    if (!userLocation) {
        alert("Địa chỉ không hợp lệ hoặc chưa được hỗ trợ.");
        return;
    }

    new google.maps.Marker({
        position: userLocation,
        map,
        title: "Vị trí của bạn",
        icon: "http://maps.google.com/mapfiles/ms/icons/blue-dot.png"
    });

    let nearest = null;
    let minDistance = Infinity;

    storeLocations.forEach(store => {
        const dx = userLocation.lat - store.position.lat;
        const dy = userLocation.lng - store.position.lng;
        const distance = Math.sqrt(dx * dx + dy * dy); // đơn vị ước lượng

        if (distance < minDistance) {
            minDistance = distance;
            nearest = store;
        }
    });

    if (nearest) {
        map.panTo(nearest.position);
        map.setZoom(15);
        new google.maps.InfoWindow({
            content: `<strong>${nearest.name}</strong><br>Đã tự động di chuyển đến cửa hàng gần nhất`
        }).open(map, nearest.marker);
    }
};

}
</script>


<!-- Load Google Maps API -->
<script async defer
    src="https://maps.googleapis.com/maps/api/js?key=AIzaSyC0lbi0RPIOQwgjSeFKYyGGP1uPG0gxRlo&callback=initMap">
</script>

<!-- Start Shop Services Area -->
<section class="shop-services section">
    <div class="container">
        <div class="row">
            <div class="col-lg-3 col-md-6 col-12">
                <div class="single-service">
                    <i class="ti-rocket"></i>
                    <h4>Free Shipping</h4>
                    <p>Orders over $100</p>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 col-12">
                <div class="single-service">
                    <i class="ti-reload"></i>
                    <h4>Free Return</h4>
                    <p>Within 30 days returns</p>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 col-12">
                <div class="single-service">
                    <i class="ti-lock"></i>
                    <h4>Secure Payment</h4>
                    <p>100% secure payment</p>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 col-12">
                <div class="single-service">
                    <i class="ti-tag"></i>
                    <h4>Best Price</h4>
                    <p>Guaranteed price</p>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- End Shop Services Area -->

@include('frontend.layouts.newsletter')
@endsection
