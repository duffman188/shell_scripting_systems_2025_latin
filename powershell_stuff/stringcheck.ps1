# Variables
[int]$one = 1
$apple = "apple"
$numstring = "500"

Write-Host "== Numeric vs String Comparisons =="

# Attempt numeric comparison (convert string to int)
try {
    if ($one -lt [int]$numstring) {
        Write-Host "$one is LESS than $numstring (numeric)"
    }
    elseif ($one -gt [int]$numstring) {
        Write-Host "$one is GREATER than $numstring (numeric)"
    }
    else {
        Write-Host "$one is EQUAL to $numstring (numeric)"
    }
}
catch {
    Write-Host "Cannot convert '$numstring' to int for numeric comparison."
}

# Force string comparison (convert int to string)
if ("$one" -lt $numstring) {
    Write-Host "'$one' is LESS than '$numstring' (alphabetical)"
}
elseif ("$one" -gt $numstring) {
    Write-Host "'$one' is GREATER than '$numstring' (alphabetical)"
}
else {
    Write-Host "'$one' is EQUAL to '$numstring' (alphabetical)"
}

# Example with a non-numeric string
try {
    if ($one -gt [int]$apple) {
        Write-Host "$one > $apple (numeric)"
    }
}
catch {
    Write-Host "Cannot convert '$apple' to int for numeric comparison."
}

if ("$one" -lt $apple) {
    Write-Host "'$one' is LESS than '$apple' (alphabetical)"
}

