while ($true) {
    Write-Host "`n--- Number Guessing Game ---"
    Write-Host "1. Classic mode: guess the computer's number"
    Write-Host "2. Race mode: you and the computer guess each other's numbers"
    Write-Host "Q. Quit"

    $mode = (Read-Host "Choose a mode").Trim().ToLowerInvariant()

    if ($mode -eq "q") {
        break
    }

    if ($mode -eq "1") {
        $target = Get-Random -Minimum 1 -Maximum 101
        $attempts = 0

        Write-Host "I'm thinking of a number between 1 and 100. Guess it!"

        while ($true) {
            $answer = Read-Host "Your guess"
            [int]$guess = 0

            if (-not [int]::TryParse($answer, [ref]$guess) -or $guess -lt 1 -or $guess -gt 100) {
                Write-Host "Please enter a whole number between 1 and 100."
                continue
            }

            $attempts++

            if ($guess -lt $target) {
                Write-Host "Too low!"
            } elseif ($guess -gt $target) {
                Write-Host "Too high!"
            } else {
                Write-Host "You guessed it in $attempts attempts!"
                break
            }
        }
    } elseif ($mode -eq "2") {
        $target = Get-Random -Minimum 1 -Maximum 101
        $low = 1
        $high = 100
        $round = 0
        $gameOver = $false

        Write-Host "The computer has chosen a number between 1 and 100."
        Write-Host "Think of a number between 1 and 100 for the computer to guess."
        Write-Host "Each round, you both get one guess. Same-round wins are a tie."

        while (-not $gameOver -and $low -le $high) {
            $round++
            Write-Host "`n--- Round $round ---"

            do {
                $answer = Read-Host "Your guess for the computer's number"
                [int]$playerGuess = 0
                $validGuess = [int]::TryParse($answer, [ref]$playerGuess) -and
                    $playerGuess -ge 1 -and $playerGuess -le 100

                if (-not $validGuess) {
                    Write-Host "Please enter a whole number between 1 and 100."
                }
            } while (-not $validGuess)

            $playerWon = $playerGuess -eq $target

            if ($playerGuess -lt $target) {
                Write-Host "Your guess is too low."
            } elseif ($playerGuess -gt $target) {
                Write-Host "Your guess is too high."
            } else {
                Write-Host "You guessed the computer's number!"
            }

            $computerGuess = [int][Math]::Floor(($low + $high) / 2)
            Write-Host "The computer guesses your number is $computerGuess."

            do {
                $computerAnswer = (Read-Host "Is your number higher, lower, or correct? (higher/lower/correct)").Trim().ToLowerInvariant()

                if ($computerAnswer -notin @("higher", "lower", "correct")) {
                    Write-Host "Please answer: higher, lower, or correct."
                }
            } while ($computerAnswer -notin @("higher", "lower", "correct"))

            $computerWon = $computerAnswer -eq "correct"

            if ($playerWon -and $computerWon) {
                Write-Host "It's a tie! You both guessed correctly in round $round."
                $gameOver = $true
            } elseif ($playerWon) {
                Write-Host "You win! You guessed the computer's number in $round rounds."
                $gameOver = $true
            } elseif ($computerWon) {
                Write-Host "The computer wins! It guessed your number in $round rounds."
                $gameOver = $true
            } elseif ($computerAnswer -eq "higher") {
                $low = $computerGuess + 1
            } else {
                $high = $computerGuess - 1
            }

            if (-not $gameOver -and $low -gt $high) {
                Write-Host "Those clues contradict each other. The race has ended."
                $gameOver = $true
            }
        }
    } else {
        Write-Host "Invalid choice. Select 1, 2, or Q."
    }
}