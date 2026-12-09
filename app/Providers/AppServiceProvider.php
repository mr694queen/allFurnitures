<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\URL;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        // Force HTTPS in production
        if (config('app.env') === 'production') {
            URL::forceScheme('https');
        }

        // Auto-create storage symlink if it doesn't exist
        $publicStorage = public_path('storage');
        $storageTarget = storage_path('app/public');

        if (!file_exists($publicStorage) && is_dir($storageTarget)) {
            try {
                symlink($storageTarget, $publicStorage);
            } catch (\Exception $e) {
                // Silently fail — symlink may require manual creation
            }
        }
    }
}
