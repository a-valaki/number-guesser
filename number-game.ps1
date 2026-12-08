
$target = Get-Random -Minimum 1 -Maximum 100
$attempts = 0

Write-Host "I am thinking of a number between 1 and 100. Guess it!"

while ($true) {
    $answer = Read-Host "Guess"
    [int]$guess = 0

    if (-not [int]::TryParse($answer, [ref]$guess)) {
        Write-Host "Please enter a whole number."
        continue
    }

    if ($guess -lt 1 -or $guess -gt 100) {
        Write-Host "Your guess must be between 1 and 100."
        continue
    }

    $attempts++

    if ($guess -lt $target) {
        Write-Host "Too low. Try again!"
    } elseif ($guess -gt $target) {
        Write-Host "Too high. Try again!"
    } else {
        Write-Host "Congratulations! You guessed the number in $attempts attempts!"
        break
    }
}