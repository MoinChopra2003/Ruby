def statistics(*args)
    len=args.length
    sum=args.sum
    avg=(sum.to_f/len).round(2)
    mini=args.min
    maxi=args.max

    return {count:len,sum:sum,average:avg,minimum:mini,maximum:maxi}
end

puts statistics(2,4,5)