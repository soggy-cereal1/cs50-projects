# MORTAR (ER)

    #### Video Demo:
    https://www.youtube.com/watch?v=jEExZ-iafkA

    #### Description:

    "MORTAR (ER)" is a text/ascii based game where you take control of an artillery turret.
    I'd like to mention that it isn't meant to try an replicate any events, past, present or, future,
    it's just meant to be a game to be played. In the game, you must deduce how to calibrate
    the turret to hit targets with randomly generated distances and windspeeds, as well as calculating
    the height at which you must aim the turret. That's just a basic overview, let's dive a bit deeper.

    The hardest part about this project wasn't coming up with the idea. I had already been inspired by an indie game called IRON NEST, where you take control of a heavy artillery turret in a modified 1930s history. I really liked the concept, buy my struggle was thinking of how to implement it. I couldn't decide between doing a text-based game, or doing something that used a lot of ascii art to communicate what's happening. I decided to go with the text based style just to make sure that it would be fully possible, as I wasn't sure what I would do for any visual aspects.

    Another design choice is the formulas not being according to real physics. I'm not skilled at physics, and every formula I tried to implement just resulted in some value being too large, ect. The formulas I implemented are fun to calculate, and work for making a delay between inputting your aim and seeing how your shot landed.

    On to the functionality, this program really just is a video game. But, it has many features to make sure it's enjoyable to play. First of all, you can select how many rounds you want to play. I implemented this because I felt like it, and because sometimes the calculations can take a while. The program fully generates the correct values that should be inputted, instead of checking the player's values, because that way I can compare each and that allows me to print "Direct hit", "near miss", "miss" instead of just "hit" or "miss". Although not central to the program, the write_text function (in the code) is just a bit of polish that I decided to add becuase the basic print function prints huge blocks of text really quickly. In addition, inputting "manual" when prompted with power or height values rewrites the instructions in the case that you forget them, or are playing longer games where scrolling back up to the instructions is a hassle.

    The only external library I used for this was figlet, but what's interesting is that originally I was going to use the math and re built-in libraries from python. I ended up removing them because my formulas didn't need complex math functions, and that I found that using an re for inputs was just not necessary.
