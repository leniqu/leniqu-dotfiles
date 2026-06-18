function phone-on --wraps='jmtpfs -o allow_other ~/phone' --description 'alias phone-on=jmtpfs -o allow_other ~/phone'
    jmtpfs -o allow_other ~/phone $argv
end
