function phone-off --wraps='fusermount -u ~/phone' --description 'alias phone-off=fusermount -u ~/phone'
    fusermount -u ~/phone $argv
end
