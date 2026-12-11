       >>SOURCE FORMAT FREE
identification division.
program-id. pension-demo.
environment division.
input-output section.
file-control.
    select insured-file assign to 'data/insured.dat'
        organization is line sequential.
    select pension-file assign to 'output/pensions.out'
        organization is line sequential.
    select error-file assign to 'output/errors.out'
        organization is line sequential.
data division.
file section.
fd insured-file.
01 input-line pic x(256).
fd pension-file.
01 pension-line pic x(80).
fd error-file.
01 error-line pic x(80).
working-storage section.
copy 'insured.cpy'.
01 eof-flag pic 9 value 0.
01 reason-text pic x(40).
01 factor-value pic 9v999 value 1.
01 pension-value pic 9(8)v99.
01 display-value pic ZZZZZZZ9.99.
01 valid-count pic 9(5) value 0.
01 error-count pic 9(5) value 0.
01 pension-rate pic 99v99 value 40.00.
procedure division.
main.
    open input insured-file
    open output pension-file error-file
    perform until eof-flag = 1
        read insured-file
            at end move 1 to eof-flag
            not at end perform process-record
        end-read
    end-perform
    close insured-file pension-file error-file
    display 'VALID=' valid-count ' INVALID=' error-count
    stop run.
process-record.
    move input-line(1:44) to insured-record
    move spaces to reason-text
    evaluate true
        when function length(function trim(input-line trailing))
             not = 44
            move 'INVALID_LENGTH' to reason-text
        when insured-id = spaces or insured-name = spaces
            move 'MISSING_ID_OR_NAME' to reason-text
        when insured-points is not numeric
        when insured-months is not numeric
        when early-months is not numeric
            move 'INVALID_NUMBER' to reason-text
        when insured-months < 60
            move 'MINIMUM_MONTHS_NOT_MET' to reason-text
        when early-months > 48
            move 'EARLY_MONTHS_OUT_OF_RANGE' to reason-text
    end-evaluate
    if reason-text = spaces
        perform calculate-pension
        add 1 to valid-count
    else
        move spaces to error-line
        string insured-id '|' function trim(reason-text)
            into error-line end-string
        write error-line
        add 1 to error-count
    end-if.
calculate-pension.
    compute factor-value = 1 - early-months * 0.003
    compute pension-value rounded =
        insured-points * pension-rate * factor-value
    move pension-value to display-value
    move spaces to pension-line
    string insured-id '|' function trim(insured-name) '|'
        function trim(display-value) into pension-line end-string
    write pension-line.
