@if(session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
@endif
@if(session('error'))
    <div class="alert alert-danger">{{ session('error') }}</div>
@endif

@extends('frontend.layouts.master')

@section('title', 'Chỉnh sửa đơn hàng')

@section('main-content')
<div class="container py-5">
    <h4>Chỉnh sửa đơn hàng: {{ $order->order_number }}</h4>

    <div class="card p-4">
        <p><strong>Số lượng:</strong> {{ $order->quantity }}</p>
        <p><strong>Tổng tiền:</strong> ${{ $order->total_amount }}</p>
        <p><strong>Trạng thái:</strong> {{ ucfirst($order->status) }}</p>

        @if(in_array($order->status, ['new', 'process']))
            <form action="{{ route('user.orders.deliver', $order->id) }}" method="POST" class="mt-3">
                @csrf
                @method('PATCH')
                <button type="submit" class="btn btn-success">Đã nhận hàng</button>
            </form>
        @endif


        <!-- Bạn có thể thêm form chỉnh sửa trạng thái nếu cần -->
        <a href="{{ route('order.track') }}" class="btn btn-info text-white fw-bold shadow mt-3">Quay lại danh sách đơn hàng</a>
    </div>
    
</div>
@endsection
