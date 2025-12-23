<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Banner extends Model
{
    protected $fillable = ['title','slug','description','photo','status'];

    // Accessor cho field photo
    public function getPhotoAttribute($value)
    {
        // Nếu DB đã lưu full URL
        if ($value && strpos($value, 'http') === 0) {
            return $value;
        }

        // Nếu có ảnh -> prepend asset()
        if ($value) {
            return asset($value);
        }

        // Nếu không có ảnh -> ảnh mặc định
        return asset('backend/img/no-image.png');
    }
}
