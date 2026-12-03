import random
import string
def genotp():
    otp=''
    for i in range(2):
        otp=otp+random.choice(string.ascii_uppercase)+random.choice(string.digits)+random.choice(string.ascii_lowercase) #'F5yT9k' random otp example
    return otp