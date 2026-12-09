<?php
// Temporary script to create storage symlink
// DELETE THIS FILE after running!

$target = __DIR__ . '/../storage/app/public';
$link   = __DIR__ . '/storage';

if (is_link($link)) {
    echo "✓ Storage link already exists: " . readlink($link);
} elseif (file_exists($link)) {
    echo "⚠ Storage folder exists but is not a symlink. Contents:<br>";
    $files = scandir($link);
    echo implode('<br>', $files);
} else {
    if (symlink($target, $link)) {
        echo "✓ Storage link created successfully!";
        echo "<br>Target: " . $target;
        echo "<br>Link: " . $link;
    } else {
        echo "✗ Failed to create symlink. Trying copy method...";
        // Fallback: check if we can at least read the storage
        if (is_dir($target)) {
            echo "<br>Storage directory exists at: " . $target;
            echo "<br>Files in storage/app/public:";
            $files = scandir($target);
            echo "<br>" . implode('<br>', array_slice($files, 0, 20));
        } else {
            echo "<br>Storage directory not found at: " . $target;
        }
    }
}

echo "<br><br><strong>IMPORTANT: Delete this file after use!</strong>";
