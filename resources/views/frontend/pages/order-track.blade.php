@extends('frontend.layouts.master')

@section('title','TEAM 7 || Order Track Page')

@section('main-content')
<!-- Breadcrumbs -->
<div class="breadcrumbs">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <div class="bread-inner">
                    <ul class="bread-list">
                        <li><a href="{{ route('home') }}">Home <i class="ti-arrow-right"></i></a></li>
                        <li class="active"><a href="javascript:void(0);">Order Track</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- End Breadcrumbs -->

<section class="tracking_box_area section_gap py-5">
    <div class="container">
        <div class="tracking_box_inner">
            <!-- <p>Nhập mã đơn hàng của bạn vào ô bên dưới và nhấn nút "Track". Mã này có trên biên nhận hoặc email xác nhận của bạn.</p>
            
            <form class="row tracking_form my-4" action="{{ route('product.track.order') }}" method="post" novalidate="novalidate">
                @csrf
                <div class="col-md-8 form-group">
                    <input type="text" class="form-control p-2" name="order_number" placeholder="Nhập mã đơn hàng">
                </div>
                <div class="col-md-8 form-group">
                    <button type="submit" class="btn submit_btn">Track Order</button>
                </div>
            </form> -->

           @auth
                <h4 class="mt-5">Đơn hàng của bạn</h4>
                @if(isset($orders) && $orders->count() > 0)
                    <table class="table table-bordered mt-3">
                        <thead>
                            <tr>
                                <th>Mã đơn hàng</th>
                                <!-- <th>Tên sản phẩm</th> -->
                                <th>Số lượng</th>
                                <th>Tổng tiền</th>
                                <th>Trạng thái</th>
                                <th>Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($orders as $order)
                            <tr>
                                <td>{{ $order->order_number }}</td>

                                
                                <td>{{ $order->quantity }}</td>
                                <td>${{ $order->total_amount }}</td>
                                <td>{{ ucfirst($order->status) }}</td>
                                <td>
                                    <a href="{{ route('user.orders.edit', $order->id) }}" class="btn btn-sm btn-warning text-white fw-bold shadow">
                                        <i class="fas fa-edit"></i> Cập Nhật Trạng Thái
                                    </a>
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                @else
                    <p>Bạn chưa có đơn hàng nào.</p>
                @endif
            @endauth


            <!-- Google Map hiển thị vị trí đơn hàng -->
            <div class="mapouter mt-5">
                <div id="map" style="height: 400px; width: 100%;"></div>
            </div>
        </div>
    </div>
</section>
@endsection

@section('scripts')
<!-- Google Maps API với ngôn ngữ tiếng Việt -->
<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyC0lbi0RPIOQwgjSeFKYyGGP1uPG0gxRlo&callback=initMap"></script>
<script>
    function initMap() {
        var defaultLocation = { lat: 21.0278, lng: 105.8342 };
        var map = new google.maps.Map(document.getElementById('map'), {
            zoom: 12,
            center: defaultLocation
        });
        var marker = new google.maps.Marker({
            position: defaultLocation,
            map: map,
            title: 'Vị trí đơn hàng'
        });
    }
    google.maps.event.addDomListener(window, 'load', initMap);
</script>
@endsection
