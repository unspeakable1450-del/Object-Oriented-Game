//Object Oriented Game: Flappy Bird
//By: Christian Vranic
//Date: 26/12/06

//Credits:
//Art assets from Superjustinbros at "https://www.spriters-resource.com"
//Font asset from paulkr at "https://github.com/paulkr"
//Sound assets from SuperTVGRFan18496 at "https://www.spriters-resource.com"
//Text functions were researched from "https://processing.org/reference/text_.html"

//REQUIRES PROCESSING SOUND LIBRARY
import processing.sound.*;

Bird bird;
ArrayList <Pipes> pipes;

PImage ground;
float groundPositionX;
float groundPositionX2;
float groundVelocityX;

PFont font;

PImage gameOver;
PImage logo;
PImage getReady;
PImage tutorial;

boolean gameStart;

PImage backgroundDay;
PImage backgroundNight;
boolean day = true;

int gameOverTimer;
boolean gameOverTimerStarted = false;

int score;
int highScore;

SoundFile sfx_die;
SoundFile sfx_hit;
SoundFile sfx_point;
SoundFile sfx_menu;
SoundFile sfx_fly;


void setup() {
  size(540, 960);
  imageMode(CENTER);
  textMode(CENTER);

  font = createFont("flappy-font.ttf", 64);
  textFont(font);
  textAlign(CENTER);

  pipes = new ArrayList <Pipes>();
  bird = new Bird(width/5, height/2);

  backgroundDay = loadImage("background_day.png");
  backgroundNight = loadImage("background_night.png");

  ground = loadImage("ground.png");
  groundVelocityX = 4;
  groundPositionX = width/2;
  groundPositionX2 = width*1.5;

  gameOver = loadImage("game_over.png");
  logo = loadImage("flappy_bird_logo.png");
  getReady = loadImage("get_ready.png");
  tutorial = loadImage("tutorial.png");

  score = 0;
  highScore = 0;

  sfx_die = new SoundFile(this, "sfx_die.wav");
  sfx_hit = new SoundFile(this, "sfx_hit.wav");
  sfx_point = new SoundFile(this, "sfx_point.wav");
  sfx_menu = new SoundFile(this, "sfx_swooshing.wav");
  sfx_fly = new SoundFile(this, "sfx_wing.wav");

  restart();
}

void draw() {
  displayBackground();



  for (int i = 0; i < pipes.size(); i++) {
    pipes.get(i).display();
    if (gameStart && !bird.dead) {
      pipes.get(i).move();
      pipes.get(i).checkPosition();
    }
  }

  bird.move();
  displayGround();
  bird.display();

  if (gameStart && !bird.dead) {
    spawn_pipes();
    checkHit();
    moveGround();
    text(score, width/2, height/10);
  }

  if (!gameStart && !bird.dead) {
    mainUi();
    text("High Score: " + highScore, width/2, height/10);
  }


  gameOver();
}

void restart() {
  gameStart = false;
  pipes.clear();

  score = 0;

  bird.position.set(width/5, height/2);
  bird.velocity.set(0, 0);
  bird.dead = false;

  gameOverTimerStarted = false;

  day = true;
  if (random(0, 3) <= 1) {
    day = false;
  }

  sfx_menu.play();
}

void checkHit() {
  float pipeLeftSide;
  float pipeRightSide;
  float topPipeBottom;
  float bottomPipeTop;

  for (int i = 0; i < pipes.size(); i++) {
    pipeLeftSide = pipes.get(i).position.x - 39;
    pipeRightSide = pipes.get(i).position.x + 39;
    topPipeBottom = pipes.get(i).position.y - 110;
    bottomPipeTop = pipes.get(i).position.y + 110;


    if (bird.position.x + 5 > pipeLeftSide && bird.position.x -5 < pipeRightSide) {
      if (bird.position.y - 5 < topPipeBottom || bird.position.y + 5 > bottomPipeTop) {
        killBird();
        sfx_hit.play();
      }
    }
  }
  if (bird.position.y + 4 > 783) {
    killBird();
    sfx_hit.play();
  }
}

void killBird() {
  bird.dead = true;
  bird.velocity.add(4, -7);
  sfx_die.play();
}

void addScore() {
  score++;
  sfx_point.play();
  if (score > highScore) {
    highScore = score;
  }
}

void mainUi() {
  if (!gameStart) {
    bird.position.set(width/5, height/2);
    bird.velocity.set(0, sin(frameCount/10.0)*4);
    image(logo, width/2, height/5, 267, 72);
    image(getReady, width/2, height/3, 276, 75);
    image(tutorial, width/2, height/1.4, 171, 150);
  }
}

void displayBackground() {
  if (day) {
    image(backgroundDay, width/2, height/2, width, height);
  } else {
    image(backgroundNight, width/2, height/2, width, height);
  }
}

void displayGround() {
  image(ground, groundPositionX, height/1.1, width, 180);
  image(ground, groundPositionX2, height/1.1, width, 180);
}

void moveGround() {
  groundPositionX -= groundVelocityX;
  groundPositionX2 -= groundVelocityX;

  if (groundPositionX <= -width/2) {
    groundPositionX = groundPositionX2 + width;
  }

  if (groundPositionX2 <= -width/2) {
    groundPositionX2 = groundPositionX + width;
  }
}

void gameOver() {
  if (bird.dead) {
    image(gameOver, width/2, height/3, 288, 63);

    if (!gameOverTimerStarted) {
      gameOverTimer = millis();
      gameOverTimerStarted = true;
    }

    if (millis() - gameOverTimer >= 1000) {
      restart();
      gameOverTimerStarted = false;
    }
  }
}

void spawn_pipes() {
  if (frameCount % 70 == 0 && gameStart) {
    pipes.add(new Pipes(width * 1.5, random(height/5, height/1.7)));
  }
}

void mousePressed() {
  bird.clicked();

  if (!gameOverTimerStarted) {
    gameStart = true;
  }
}

void keyPressed() {
  bird.clicked();

  if (!gameOverTimerStarted) {
    gameStart = true;
  }
}
