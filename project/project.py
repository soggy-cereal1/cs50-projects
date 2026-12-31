class ManualAsk(Exception):
    pass

import re
import random
import time
from pyfiglet import Figlet
import sys

f = Figlet(font = "slant")
rules = "When prompted with your aim, you need to input an integer for power, and an integer for target height. The turret will do the rest for you, but please input integers."
rules2 = "To get the power you need for the shot, divide your target's distance by 20, and then subtract the windspeed times 1.5 from it."
rules3 = "Your target's height is the target distance divided by 4500, times 750."

#Start "menu"
def main():
    print(f.renderText("MORTAR (ER)"), end = "")
    time.sleep(1)
    print("By me!")
    time.sleep(1)
    input("Press enter to begin: ")
    initialize()

#Initialize with some story stuff, not that important
def initialize():
    time.sleep(1)
    write_text("INCOMING TELEGRAM FROM GEN ERICGU Y.")
    print()
    time.sleep(1)
    write_text("Hello.")
    print()
    time.sleep(0.5)
    write_text("You are the commander of the artillery turret aboard the [REDACTED] ship. Your job is to destroy enemy encampments using the information we give you.")
    print()
    time.sleep(0.5)
    write_text("Here are your instructions. Refer to them at any time by inputting \"manual\" when prompted to input your power value." + "\n")
    write_rules(rules, rules2, rules3)
    start_game()

#Writes text in a character by character basis.
def write_text(text):
    writtentext = 0
    for i in text:
        print(i, end="", flush = True)
        writtentext += 1
        if writtentext > 60 and i == " ":
            print()
            writtentext = 0
        time.sleep(0.05)

#Writes the manual
def write_rules(rules, rules2, rules3):
    print("-----------MANUAL: -----------")
    time.sleep(1)
    print(r"""
       . - - .
     /         \
_|= /           v
\ /           *\|/*
               ***
""")
    time.sleep(1)

    write_text(rules)
    print()
    write_text(rules2)
    print()
    write_text(rules3)
    print()
    print("------------------------------")

#Game logic, scoring.
def start_game():
    input("Good luck. Press enter to begin ")
    roundstotal = int(input("How many rounds do you want to play? (Input a clean number) ").strip(" "))
    roundsleft = roundstotal
    score = 0
    while True:
        wind_speed = random.randint(-25, 25)
        target_distance = random.randint(1500, 4500)
        while True:
            print(write_current_round_values(wind_speed, target_distance, roundsleft))
            time.sleep(0.7)
            perfect_velocity, perfect_height, delay_time = calculate_perfect_values(target_distance, wind_speed)
            try:
                player_power = get_player_power(input("POWER: "))
                player_target_height = get_player_height(input("TARGET HEIGHT: "))
                break
            except ValueError:
                write_text("Not a valid aim! Please input integers only!")
                continue
            except ManualAsk:
                write_rules(rules, rules2, rules3)
                input("Press enter when ready: ")
                continue
        power_difference = abs(perfect_velocity - player_power)
        height_difference = abs(perfect_height - player_target_height)
        time.sleep(delay_time)

#Scoring logic
        if power_difference <= 2 and height_difference <= 15:
            print(f.renderText("DIRECT HIT!"))
            score += 1
        elif power_difference <= 10 and height_difference <= 50:
            print(f.renderText("NEAR MISS!"))
        else:
            print(f.renderText("MISS!"))
        roundsleft = roundsleft - 1
        time.sleep(1)
        write_text("Next target.")
        print()
        time.sleep(1)
        if roundsleft == 0:
            write_text("You have run out of shells.")
            print()
            write_text(f"You managed to hit {score} out of {roundstotal} targets.")
            print()
            time.sleep(1)
            sys.exit("Thank you for playing the game!")

#Write the current values of target distance, windspeed, and rounds left for the round.
def write_current_round_values(winspeed, targetdist, roundsleft):
    return f"Your target is {targetdist} meters from you.\nWindspeed is {winspeed} meters per second.\nYour remaining amount of shells is {roundsleft}.\n"

#Get an answer key for the values
def calculate_perfect_values(targdist, winspeed):
    perfect_target_height = (targdist / 4500.0) * 750.0
    base_time = max(1.5, targdist / 1000.0)
    height_delay = round(perfect_target_height / 150.0)
    time_total = base_time + height_delay
    perfect_velocity = (targdist / 20) - (winspeed * 1.5)
    return [round(perfect_velocity), round(perfect_target_height), time_total]

#make sure the player's aim is inputted as an integer
def get_player_power(input):
    if input == "manual":
        raise ManualAsk
    int(input)
    if "." in input:
        raise ValueError
    return(int(input))

def get_player_height(input):
    if input == "manual":
        raise ManualAsk
    int(input)
    if "." in input:
        raise ValueError
    return(int(input))

if __name__ == "__main__":
    main()

