--implementation through strings
function isPalindrome(x)
    -- Convert number to string
    local str = tostring(x)

    -- Reverse the string
    local reversedStr = str:reverse()

    -- Check if original and reversed strings are the same
    return str == reversedStr
end

-- Test cases
print(isPalindrome(121))  -- Output: true
print(isPalindrome(-121)) -- Output: false
print(isPalindrome(10))   -- Output: false
print(isPalindrome(0))    -- Output: true






--implementaion through numbers
function isPalindrome(x)
    -- Negative numbers are not palindromes
    if x < 0 then return false end

    -- Numbers ending in 0 (except 0 itself) can't be palindromes
    if x ~= 0 and x % 10 == 0 then return false end

    local reversedHalf = 0
    local originalX = x

    -- Reverse half of the number
    while x > reversedHalf do
        reversedHalf = reversedHalf * 10 + x % 10
        x = math.floor(x / 10)
    end

    -- Check if the original first half equals the reversed second half
    return x == reversedHalf or x == math.floor(reversedHalf / 10)
end

-- Test cases
print(isPalindrome(121))  -- Output: true
print(isPalindrome(-121)) -- Output: false
print(isPalindrome(10))   -- Output: false
print(isPalindrome(0))    -- Output: true
