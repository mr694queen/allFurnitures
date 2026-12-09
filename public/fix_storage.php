<?php
// Storage diagnostic & fix script
// DELETE THIS FILE after fixing!

$publicStorage = __DIR__ . '/storage';
$storageTarget = __DIR__ . '/../storage/app/public';
$realTarget    = realpath($storageTarget);

echo "<h2>Storage Diagnostic</h2>";
echo "<pre>";

echo "public/storage path  : " . $publicStorage . "\n";
echo "storage/app/public   : " . $storageTarget . "\n";
echo "realpath of target   : " . ($realTarget ?: 'NOT FOUND') . "\n\n";

echo "is_link(public/storage)   : " . (is_link($publicStorage)   ? 'YES' : 'NO') . "\n";
echo "is_dir(public/storage)    : " . (is_dir($publicStorage)    ? 'YES' : 'NO') . "\n";
echo "file_exists(public/storage): " . (file_exists($publicStorage) ? 'YES' : 'NO') . "\n\n";
echo "is_dir(storage/app/public): " . (is_dir($storageTarget)    ? 'YES' : 'NO') . "\n\n";

if (is_link($publicStorage)) {
    echo "✓ Symlink already exists!\n";
    echo "  Links to: " . readlink($publicStorage) . "\n\n";

    // List files in storage
    echo "Files in storage:\n";
    $dirs = glob($storageTarget . '/*');
    foreach ($dirs as $d) {
        echo "  - " . basename($d) . "\n";
        $files = glob($d . '/*');
        foreach (array_slice($files, 0, 3) as $f) {
            echo "    · " . basename($f) . "\n";
        }
    }

} elseif (file_exists($publicStorage)) {
    echo "⚠ public/storage EXISTS but is NOT a symlink (it's a real folder)\n";
    echo "  This is OK — Hostinger may have created it as a folder.\n";
    echo "  Checking if it has content...\n";
    $files = glob($publicStorage . '/*/*');
    echo "  Files found: " . count($files) . "\n";
    foreach (array_slice($files, 0, 5) as $f) {
        echo "  - " . str_replace($publicStorage, '', $f) . "\n";
    }
} else {
    echo "✗ public/storage does NOT exist. Creating symlink...\n\n";

    if (!is_dir($storageTarget)) {
        echo "✗ storage/app/public directory not found!\n";
        echo "  Creating it...\n";
        mkdir($storageTarget, 0775, true);
    }

    if (@symlink($realTarget ?: $storageTarget, $publicStorage)) {
        echo "✓ Symlink created successfully!\n";
    } else {
        echo "✗ symlink() failed. Trying to copy files instead...\n";

        // Fallback: copy storage files to public/storage
        if (mkdir($publicStorage, 0775, true)) {
            echo "✓ Created public/storage folder.\n";
            echo "  Files will be accessible after next upload.\n";
        } else {
            echo "✗ Could not create folder either.\n";
            echo "  Please create symlink manually in Hostinger File Manager:\n";
            echo "  Target: ../storage/app/public\n";
            echo "  Name: storage (inside public/ folder)\n";
        }
    }
}

echo "\n--- PHP Info ---\n";
echo "PHP version: " . PHP_VERSION . "\n";
echo "symlink() available: " . (function_exists('symlink') ? 'YES' : 'NO') . "\n";
echo "Current user: " . (function_exists('posix_getpwuid') ? posix_getpwuid(posix_geteuid())['name'] : 'unknown') . "\n";

echo "</pre>";
echo "<p style='color:red'><strong>⚠ DELETE THIS FILE after use: /public/fix_storage.php</strong></p>";
