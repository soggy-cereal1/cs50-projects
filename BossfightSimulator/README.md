# Bossfight Simulator
#### Video Demo: <https://youtu.be/WxHChW3tQLI>
## Introduction
Bossfight Simulator is a remake of a scratch game I made in middle school of the same name. If you'd like to try it out, here's the link: https://scratch.mit.edu/projects/1246265498/. This was one of the most ambitious programming projects I took on, at least in middle school, and I took great pride in it. This project is a remake in Lua using LÖVE2D. Originally, this was going to be a remaster, and be way bigger than the original, but many, many things didn't make the final cut, so this is more of a '1.0', or beta if you will. The game revolves around you, the player, fighting a deleterious boss to bring peace back to your world (there's more of a story in the original). You must survive and kill the boss, eating through it's 25000 health compared to your five. In its essence, the game is a meme-game, perchance (as it was originally intended to be), with the scribbled artstyle, and very climatic ending (look at the video.) This is a scoped down version of the original, so it isn't too huge. This project was a whole lot of fun to make, and I really enjoyed learning Lua. Below I will detail the rest.

## Gameplay and Controls
Bossfight Simulator is a 2D Boss Fighting shooter with bullet-hell elements, with quick movement and attacks. Movement is achieved through the use of WASD, and the left click is used to throw a punch with a short cooldown and can be held. You begin with 5 hp, the Boss with 25000, and each time you hit a slash on the boss, you deal 1000 damage. The boss has two attacks, a charge when cornered, and a shotgun blast, telegraphed by a change in color. Making contact with the boss or one of his bullets will result in you taking one damage, being knocked back, and the window shaking. Upon reaching zero hp, you are sent to the menu, where you can try again. Upon the boss hitting zero hp, the ultra-emotional ending sequence plays out, which I shan't spoil. You can start the game by pressing space in the menu. As for the controls, that's all. Originally, a shop was to be added, but that didn't make the final cut of this version (it is in the scratch version, however.) More gameplay will be added in the remaster, of this remake, I suppose.

## File Breakdown
This is the file breakdown of the project, detailing each file.
### main.lua
This file is the orchestration file, the int main(void), if you will. It contains all of my other files as 'libraries' to use and update all at once, as well as containing the game logic and menu calculations.
It's actually quite short, as the real juicy center is in player.lua and boss.lua.
### player.lua
This is the file for all of the player code! It's where I discovered my love of lua tables, and also all of my hate for lua operator binding (why does 'not' bind tighter than inequality operators?). There is code for the player's eyes blinking, slashing code, damage taking, and also the drawing of the player.
### boss.lua
This is where the boss' animation, movement code, and death sequence are located. This was probably the hardest file to code, considering the high amount of trigonometry which I'm not too comfortable with (as a freshman in highschool,) and also the painful coding of the boss' AI, which is actually not intellgient, so I dubbed it Artificial Unintelligence, or AUNL for short. The boss's 2 attacks are coded here as well.
### player_health.lua
This is code for the player's healthbar, fun to make because I got to draw cool health sprites, not fun because I had to sift through many errors to get this to work, but it looks good in the end, so its fine!
### boss_bullets.lua
The code for the boss's bullets. This originally was code for the player's bullets, before I decided to give the player a meele slash.
### shake.lua
Code specifically for shaking the screen. I didn't put this in utils because it introduced variables that I wanted to keep seperated.
### utils.lua
Collision and repeated use functions such as clamping the objects to the screen, and also calculating collisions.
### sounds
Folder containing all audio files used in the game
### sprites
Folder containing all sprites used in the game, with player and player_health sprites being in their own folders.
## Design
Oh, boy, there were many design choices that got changed in the making of this. Originally, there were supposed to be ten unique endings, 20, shop upgrades, much cleaner animations, and much more content in general. However, I realized that I would be best served making that AFTER I turned in this project because I had deadlines to meet and that was way too much to make. The scope creep was crazy. The choice to make the player have a meele slash was late into development too. I had made the boss dash back if you got to close, but it didn't matter if you had a projectile, so instead it seemed better to make a meele slash that forced you to chase the boss and trigger its affectionately named "lash out like my cat" attack when cornered. Also, while playing, you may notice that your slash has weirdly, non-visually long range, and it's because I made the slash sprites only double the player length which was tiny, so I added some extra range for player's sake.
## How to Run

1. Download and install **LÖVE (LÖVE2D)** from [love2d.org](https://love2d.org).
2. Download or clone this project folder onto your computer (making sure `main.lua` and all `.lua` and asset files stay in the same directory).
3. Run the game by either dragging the project folder onto the `love.exe` / `love.app` icon, or opening a terminal inside the project folder and running:
   ```bash
   love .
   ```
WARNING: DO NOT ATTEMPT TO RUN IN CS50 CODESPACES, AS IT MAY CAUSE ERRORS AS IT REQUIRES A LOCAL DESKTOP WINDOW TO FUNCTION

