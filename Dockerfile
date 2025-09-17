FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3","-c","\
def isHappy(n):\n\
    seen = set()\n\
    while n != 1 and n not in seen:\n\
        seen.add(n)\n\
        next_val = 0\n\
        while n > 0:\n\
            k = n % 10\n\
            next_val += k * k\n\
            n //= 10\n\
        n = next_val\n\

    return n == 1\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]