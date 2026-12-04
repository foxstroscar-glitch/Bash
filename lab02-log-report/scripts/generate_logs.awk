BEGIN {
    srand(seed)

    statuses[1] = 200
    statuses[2] = 200
    statuses[3] = 200
    statuses[4] = 301
    statuses[5] = 302
    statuses[6] = 400
    statuses[7] = 403
    statuses[8] = 404
    statuses[9] = 500
    statuses[10] = 503

    urls[1] = "/"
    urls[2] = "/index.html"
    urls[3] = "/login"
    urls[4] = "/api/users"
    urls[5] = "/api/products"
    urls[6] = "/about"
    urls[7] = "/search?q=bash"
    urls[8] = "/search?q=linux"
    urls[9] = "/items?page=2&limit=20"
    urls[10] = "/profile?id=123"

    for (i = 1; i <= count; i++) {
        if (i % 997 == 0) {
            print "BROKEN LOG RECORD " i
            continue
        }

        if (i % 10 == 0)
            ip = "2001:db8::" (i % 256)
        else
            ip = "192.0.2." (i % 250 + 1)

        day = (int((i - 1) / 86400) % 7) + 1
        hour = int((i - 1) / 3600) % 24
        minute = int((i - 1) / 60) % 60
        second = (i - 1) % 60

        timestamp = sprintf("%02d/Nov/2026:%02d:%02d:%02d +0300", day, hour, minute, second)

        method = (i % 5 == 0 ? "POST" : "GET")
        url = urls[int(rand() * 10) + 1]
        status = statuses[int(rand() * 10) + 1]
        bytes = int(rand() * 5000) + 100
        duration = sprintf("%.3f", rand() * 2)

        printf "%s - - [%s] \"%s %s HTTP/1.1\" %d %d \"-\" \"TestAgent/1.0\" %s\n", ip, timestamp, method, url, status, bytes, duration
    }
}
