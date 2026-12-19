/*
  PROJECT TITLE: Duck Hunter
  By: Felix Sylvino D. Abellanosa
  December 15 2026

  i love games, and one of my beloved child hood is duck hunt. 
  an NES an 8bit game.. Aim the gun and start shooting. thats what
  i would like to recreate today. 
  
  1. Using Mouse inputs - for tiggers 
  
  2. loops - for drawing ducks and updates for displaying the screen
  
  3. if else statements - checks game state, checks if duck 
  is hit, and checks result
  
  4. Stored info and value - for variables and array to store 
  score, attempts, max attempt, game state,
  duck postion x & y, duck speed, and duck active
  
  INSTRUCTIONS:
  1. press start 
  2. your mouse is your handy shotgun for ducks
  3. aim for the ducks and dinner is yours
  4. You have 25 bullets, so aim well
*/



// states for each screens
int gameState = 0;
// 0 Title Screen
// 1 Game
// 2 Results Screen

// stored values
int score = 0;
int attempts = 0;
int maxAttempts = 25;

float duckX;
float duckY;
float duckSpeed;

boolean duckActive = false;

// using array for Result messages
String[] resultMessages = {
  "try again? :(",
  "GOOD JOB! :D",
  "PERFECT! ^o^"
};

// screen size
void setup() {
  size(800, 600);
  textAlign(CENTER, CENTER);
  textSize(25);
}

// drawing loop
void draw() {

  background(135, 206, 235);

  // background 
  drawBackground();

  if (gameState == 0) {
    titleScreen();
  }

  else if (gameState == 1) {
    gameScreen();
  }

  else if (gameState == 2) {
    resultsScreen();
  }
}

// the sky
void drawBackground() {

  // the grass
  fill(80, 170, 75);
  rect(0, 470, 800, 130);

  // pretty sunshine
  fill(255, 220, 70);
  ellipse(700, 90, 90, 90);
  
}

// title menu 
void titleScreen() {

  fill(255);
  textSize(65);
  text("DUCK SEASON", 400, 200);

  textSize(22);
  text("Catch as many ducks as you can!", 400, 270);

  drawButton("START GAME", 300, 350, 200, 65);

  textSize(17);
  fill(255);
  text("You only have 25 bullets", 400, 455);
}

// gameee 
void gameScreen() {

  // display for score and attempts
  fill(255);
  textSize(22);

  text("Score: " + score, 120, 35);

  text("Attempts: " + attempts +
       " / " + maxAttempts, 650, 35);

  // duck spawner in need
  if (!duckActive) {
    spawnDuck();
  }

  // update Duckies
  updateDuck();

  // update to draw the duck
  drawDuck(duckX, duckY);

  // update positions and Draw aim sight
  drawAim();

  // uhhh text 
  fill(255);
  textSize(17);
  text("Time to hunt for DINNER!!", 400, 540);
}

/* randomized duscks spawn 

Used ai Chapt gpt, to implement randomization for duck spawns

modified duck positions and levels where ducks would not go out of bounds
*/
void spawnDuck() {

  duckX = -80;

  duckY = randomDuckY();

  duckSpeed = random(9, 19);

  duckActive = true;
}

// Possible postions for ducks
float randomDuckY() {

  return random(120, 400);
}

// change duck speed
void updateDuck() {

  duckX += duckSpeed;

  // new duck if maka takas ang duck
  if (duckX > width + 80) {
    spawnDuck();
  }
}

// The Duck colors
void drawDuck(float x, float y) {

  // Body 
  fill(#8B4513);
  ellipse(x, y, 85, 55);

  // Head
  fill(#4CAF50);
  ellipse(x + 38, y - 25, 42, 42);

  // Beak 
  fill(255, 150, 30);
  triangle(
    x + 55, y - 28,
    x + 78, y - 20,
    x + 55, y - 14
  );

  // Eye 
  fill(0);
  ellipse(x + 43, y - 30, 6, 6);
  
  // Wing 
  fill(#D3D3D3);
  ellipse(x - 5, y - 5, 40, 25);
}

/* shotgun aim sight 

Used ai Chapt gpt, to properly make it look like a sight

modified colors and size
*/
void drawAim() {

  stroke(255, 0, 0);
  strokeWeight(2);

  line(mouseX - 15, mouseY,
       mouseX + 15, mouseY);

  line(mouseX, mouseY - 15,
       mouseX, mouseY + 15);

  noFill();
  ellipse(mouseX, mouseY, 30, 30);

  noStroke();
}

/* the thing that makes sure if the duck was hit

Used ai Chapt gpt, to make the core mechanic work

modified the use of float to store values
*/
boolean hitDuck(float px, float py) {

  float distance = dist(px, py, duckX, duckY);

  return distance < 45;
}

// triggerrs
void mousePressed() {

  // checks if start button is clicked in state 0
  if (gameState == 0) {

    if (mouseX > 300 && mouseX < 500 &&
        mouseY > 350 && mouseY < 415) {

      score = 0;
      attempts = 0;

      spawnDuck();

      gameState = 1;
    }
  }

  // game timee
  else if (gameState == 1) {

    attempts++;

    // check if duck is hit again
    if (hitDuck(mouseX, mouseY)) {

      score++;
    }

    // duck spawn when start
    spawnDuck();

    // if attempts are maxed end game
    if (attempts >= maxAttempts) {

      gameState = 2;
    }
  }

 /* ending of game

Used ai Chapt gpt, for conditioning for if else conditions

modified the values for result messages , and displayed text sizes etc
*/
  else if (gameState == 2) {

    if (mouseX > 300 && mouseX < 500 &&
        mouseY > 380 && mouseY < 445) {

      score = 0;
      attempts = 0;

      gameState = 0;
      duckActive = false;
    }
  }
}

// text for results
void resultsScreen() {

  fill(255);
  textSize(50);
  text("GAME OVER!", 400, 160);

  textSize(30);
  text("Final Score: " + score +
       " / " + maxAttempts, 400, 240);

  // the if else conditioning
  if (score == 25) {

    textSize(38);
    text(resultMessages[2], 400, 310);

  }

  else if (score >= 20) {

    textSize(38);
    text(resultMessages[1], 400, 310);

  }

  else {

    textSize(38);
    text(resultMessages[0], 400, 310);
  }

  drawButton("PLAY AGAIN", 300, 380, 200, 65);
}

 /* the custom function parameters

Used ai Chapt gpt, to properly set function with parameters afteer errors

modified to set to my specific custom functions
*/
void drawButton(
  String label,
  float x,
  float y,
  float w,
  float h
) {

  fill(40, 110, 60);
  rect(x, y, w, h, 12);

  fill(255);
  textSize(23);
  text(label, x + w/2, y + h/2);
}
