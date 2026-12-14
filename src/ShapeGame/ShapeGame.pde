//Olivia Wang | 8/24/26 | ShapeGame
import processing.sound.*;
Target t1, t2, t3;
Player player1;
Player player2;
boolean shapeOverlap = false;
SinOsc sound;
int current;
int total_time = 20000;
int goal;
boolean stop = false;
int timeLeft;
ArrayList<Target> t;

void setup() {//Runs once at startup
  size(600, 800);
  background(#5C76DE);

  sound = new SinOsc(this);
  frameRate(30);
  t1 = new Target();
  t2 = new Target();
  t3 = new Target();
  PImage img1 = loadImage("Chipmunk_ShapeGameSprite.png");
  PImage img2 = loadImage("smiley.png");
  player1 = new Player(img1);
  player2 = new Player(img2);
  current = millis();
  goal = int(random(1, 10));
}

void draw() {
  background(#5C76DE);
  t1.display();
  t2.display();
  t3.display();
  //if the win or lose condition has not been met
  if (!stop) {
    if (player1.score == goal || player2.score == goal) {
      stop = true;
    }
    //check for collision
    //float closestX = constrain(x, tarx, tarx+50);
    //float closestY = constrain(y, tary, tary+50);
    //float distance = dist(x, y, tarx, tary);
    t = new ArrayList<Target>();
    t.add(t1);
    t.add(t2);
    t.add(t3);
    for (int i=0; i<t.size(); i++) {
      Target tar = t.get(i);
      if (tar.wasHit(player1)) {
        tar.relocate();
        shapeOverlap = true;
        if (shapeOverlap) {
          sound.play(440, 0.5);
          player1.score += 1;
          shapeOverlap = false;
        }
      } else if (tar.wasHit(player2)) {
        tar.relocate();
        shapeOverlap = true;
        if (shapeOverlap) {
          sound.play(440, 0.5);
          player2.score += 1;
          shapeOverlap = false;
        }
      } else {
        if (!shapeOverlap) {
          sound.stop();
          shapeOverlap = true;
        }
      }
    }
    //score panel
    scorePanel();
    //player
    player1.display();
    player2.display();
    //timer
    timeLeft = (total_time - (millis() - current))/1000;
    if (timeLeft > 0) {
      fill(255);
      text("Time left: " + timeLeft, 450, 24);
    } else {
      stop =true;
    }
  }
  if (stop) {
    // Draw the permanent text
    fill(255);
    if (player1.score == goal) {
      textSize(32);
      text("Player 1 won!", 60, 100);
      continueGame();
    } else if (player2.score == goal){
      textSize(32);
      text("Player 2 won!", 60, 100);
      continueGame();
    } else {
      textSize(32);
      text("GAME OVER!", 85, 100);
      text("The goal was not reached", 10, 150);
      text("in time :(", 120, 185);
      continueGame();
    }
  }
}
void continueGame() {
  text("Press y to play again", 40, 350);
  text("and n to exit", 40, 400);
  if (keyPressed) {
    if (key == 'y' || key == 'Y') {
      stop = false;
      player1.score = 0;
      player2.score = 0;
      goal = int(random(1, 10));
      current = millis();
      timeLeft = (total_time - (millis() - current))/1000;
    } else if (key == 'n' || key == 'N') {
      exit();
    }
  }
}
void keyPressed() {
  player1.letters();
  player2.arrows();
}
void scorePanel() {
  fill(23, 44, 200, 127);
  rect(0, 0, width, 30);
  textSize(20);
  fill(255);
  text("Player 1 score: " + player1.score, 100, 24);
  text("Player 2 score: " + player2.score, 270, 24);
  text("Goal: " + goal, 20, 24);
}
