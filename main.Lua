-- ==========================================
-- Number Guess Game
-- Version: 2.0
-- Author: frxzenvoid
-- Language: Lua
-- License: MIT
-- ==========================================

math.randomseed(os.time())

local DIFFICULTIES = {
    ["1"] = { name = "Easy", min = 1, max = 50, attempts = 10 },
    ["2"] = { name = "Normal", min = 1, max = 100, attempts = 7 },
    ["3"] = { name = "Hard", min = 1, max = 500, attempts = 10 }
}

local totalGames = 0
local wins = 0
local bestAttempts = {}

local function printLine()
    print("========================================")
end

local function readInput(prompt)
    io.write(prompt)
    local input = io.read()

    if input == nil then
        return nil
    end

    return input:match("^%s*(.-)%s*$")
end

local function readInteger(prompt, minValue, maxValue)
    while true do
        local input = readInput(prompt)

        if input == nil then
            return nil
        end

        local number = tonumber(input)
        if number and number == math.floor(number) then
            if number >= minValue and number <= maxValue then
                return number
            end
        end

        print("Please enter a whole number between " .. minValue .. " and " .. maxValue .. ".")
    end
end

local function chooseDifficulty()
    while true do
        printLine()
        print("Choose a difficulty:")
        print("1. Easy   (1-50, 10 attempts)")
        print("2. Normal (1-100, 7 attempts)")
        print("3. Hard   (1-500, 10 attempts)")

        local choice = readInput("Your choice (1-3): ")
        if choice == nil then
            return nil
        end

        local difficulty = DIFFICULTIES[choice]
        if difficulty then
            return difficulty
        end

        print("Invalid choice. Please select 1, 2, or 3.")
    end
end

local function playRound(difficulty)
    local secretNumber = math.random(difficulty.min, difficulty.max)
    local attemptsUsed = 0

    printLine()
    print("Difficulty: " .. difficulty.name)
    print("I picked a number between " .. difficulty.min .. " and " .. difficulty.max .. ".")
    print("You have " .. difficulty.attempts .. " attempts to guess it.")
    print("Enter 'q' at any guess prompt to return to the main menu.")
    printLine()

    while attemptsUsed < difficulty.attempts do
        local input = readInput("Guess (" .. (attemptsUsed + 1) .. "/" .. difficulty.attempts .. "): ")

        if input == nil then
            return "exit"
        elseif input:lower() == "q" then
            print("Returning to the main menu...")
            return "menu"
        end

        local guess = tonumber(input)
        if not guess or guess ~= math.floor(guess) then
            print("Invalid input. Enter a whole number.")
        elseif guess < difficulty.min or guess > difficulty.max then
            print("Your guess must be between " .. difficulty.min .. " and " .. difficulty.max .. ".")
        else
            attemptsUsed = attemptsUsed + 1

            if guess < secretNumber then
                print("Too low! Try a higher number.")
            elseif guess > secretNumber then
                print("Too high! Try a lower number.")
            else
                printLine()
                print("Congratulations! You guessed it!")
                print("Secret number: " .. secretNumber)
                print("Attempts used: " .. attemptsUsed)
                printLine()

                totalGames = totalGames + 1
                wins = wins + 1

                local previousBest = bestAttempts[difficulty.name]
                if not previousBest or attemptsUsed < previousBest then
                    bestAttempts[difficulty.name] = attemptsUsed
                    print("New personal best for " .. difficulty.name .. " difficulty!")
                end

                if attemptsUsed <= 3 then
                    print("Excellent work — an outstanding guess!")
                elseif attemptsUsed <= math.ceil(difficulty.attempts / 2) then
                    print("Great job!")
                else
                    print("You got it! Keep practicing to improve your score.")
                end

                return "won"
            end

            local remaining = difficulty.attempts - attemptsUsed
            if remaining > 0 then
                print("Attempts remaining: " .. remaining)
            end
        end
    end

    printLine()
    print("Out of attempts! Better luck next time.")
    print("The correct number was: " .. secretNumber)
    printLine()
    totalGames = totalGames + 1
    return "lost"
end

local function showStats()
    printLine()
    print("SESSION STATS")
    print("Completed games: " .. totalGames)
    print("Wins: " .. wins)

    if totalGames > 0 then
        print(string.format("Win rate: %.1f%%", (wins / totalGames) * 100))
    end

    print("Best attempts by difficulty:")
    for _, name in ipairs({ "Easy", "Normal", "Hard" }) do
        local best = bestAttempts[name]
        print("  " .. name .. ": " .. (best and tostring(best) .. " attempt(s)" or "No wins yet"))
    end
    printLine()
end

local function main()
    while true do
        printLine()
        print("       NUMBER GUESS GAME v2.0")
        printLine()
        print("1. Play")
        print("2. View session stats")
        print("3. Quit")

        local choice = readInput("Select an option (1-3): ")
        if choice == nil or choice == "3" then
            break
        elseif choice == "1" then
            local difficulty = chooseDifficulty()
            if difficulty == nil then
                break
            end
            local result = playRound(difficulty)
            if result == "exit" then
                break
            end
        elseif choice == "2" then
            showStats()
        else
            print("Invalid choice. Please select 1, 2, or 3.")
        end
    end

    print("Thanks for playing Number Guess!")
    if totalGames > 0 then
        print("Final record: " .. wins .. " win(s) out of " .. totalGames .. " completed game(s).")
    end
end

main()