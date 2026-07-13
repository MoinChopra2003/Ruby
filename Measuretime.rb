def measureTime
    start_time=Time.now
    yield
    end_time=Time.now
    puts"Execution time #{end_time-start_time}"
end
measureTime do
    sleep(1)
end