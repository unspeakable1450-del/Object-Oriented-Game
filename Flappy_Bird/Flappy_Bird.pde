//Object Oriented Game: Flappy Bird
//Made by: Christian Vranic
//Student #: 991866537
//Date: 26/12/07

//Credits:
//Art assets from Superjustinbros at "https://www.spriters-resource.com"
//Font asset from paulkr at "https://github.com/paulkr"
//Sound assets from SuperTVGRFan18496 at "https://www.spriters-resource.com"
//Text functions and fonts were researched from "https://processing.org/reference/text_.html"

//REQUIRES PROCESSING SOUND LIBRARY
import processing.sound.*;

//variable declarations for:
//classes
Bird bird;
ArrayList <Pipes> pipes;

//ground
PImage ground;
float groundPositionX;
float groundPositionX2;
float groundVelocityX;

//background
PImage backgroundDay;
PImage backgroundNight;
boolean day = true;

//text format
PFont font;

//UI
PImage gameOver;
PImage logo;
PImage getReady;
PImage tutorial;

//game state
boolean gameStart;

//game over timer
int gameOverTimer;
boolean gameOverTimerStarted = false;

//score
int score;
int highScore;

//sounds
SoundFile sfx_die;
SoundFile sfx_hit;
SoundFile sfx_point;
SoundFile sfx_menu;
SoundFile sfx_fly;

void setup() {
  //set screen size to simulate mobile screen
  size(540, 960);
  
  //center alignments
  imageMode(CENTER);
  textMode(CENTER);
  textAlign(CENTER);
  
  //initalizes and sets font
  font = createFont("flappy-font.ttf", 64);
  textFont(font);
  
  //initalizes classes
  pipes = new ArrayList <Pipes>();
  bird = new Bird(width/5, height/2);
  
  //initalizes backgrounds
  backgroundDay = loadImage("background_day.png");
  backgroundNight = loadImage("background_night.png");
  
  //initalizes ground image, velocity, and positions
  ground = loadImage("ground.png");
  groundVelocityX = 4;
  groundPositionX = width/2;
  groundPositionX2 = width*1.5;

  //initalizes UI elements
  gameOver = loadImage("game_over.png");
  logo = loadImage("flappy_bird_logo.png");
  getReady = loadImage("get_ready.png");
  tutorial = loadImage("tutorial.png");
  
  //initalizes score
  score = 0;
  highScore = 0;
  
  //initalizes sounds
  sfx_die = new SoundFile(this, "sfx_die.wav");
  sfx_hit = new SoundFile(this, "sfx_hit.wav");
  sfx_point = new SoundFile(this, "sfx_point.wav");
  sfx_menu = new SoundFile(this, "sfx_swooshing.wav");
  sfx_fly = new SoundFile(this, "sfx_wing.wav");
  
  //calls the restart function at the begining of the game
  restart();
}

void draw() {
  //draws the day or night background
  displayBackground();
  
  //grabs all active pipes: displays, moves, and checks if they should grant a point or despawn (while the game is active)
  for (int i = 0; i < pipes.size(); i++) {
    pipes.get(i).display();
    if (gameStart && !bird.dead) {
      pipes.get(i).move();
      pipes.get(i).checkPosition();
    }
  }
  
  //shows the ground behind bird
  displayGround();
  
  //moves then displays bird
  bird.move();
  bird.display();
  
  //while the game is active: spawns pipes, checks if the bird was hit, and moves the ground
  if (gameStart && !bird.dead) {
    spawn_pipes();
    checkHit();
    moveGround();
    text(score, width/2, height/10);
  }
  
  //detects when the main menu UI should be shown
  if (!gameStart && !bird.dead) {
    mainUi();
  }

  //calls function that checks if game is over
  gameOver();
}

//resets everything to be ready for a new round
void restart() {
  //ends the games active state
  gameStart = false;
  
  //clears all pipes in the arrayList
  pipes.clear();
  
  //resets the score
  score = 0;
  
  //moves the bird as a safe measure incase mainUI does it too late
  bird.position.set(width/5, height/2);
  bird.velocity.set(0, 0);
  
  //resurrects the bird
  bird.dead = false;
  
  //turns of the game over timer incase gameover() didnt
  gameOverTimerStarted = false;
  
  //gives the background a 1/3 chance to be night each round
  day = true;
  if (random(0, 3) <= 1) {
    day = false;
  }
  
  //plays a swooshing sound effect on reset
  sfx_menu.play();
}

//checks if the bird hit anything, and kills if it did
void checkHit() {
  //declares hitbox varables
  float pipeLeftSide;
  float pipeRightSide;
  float topPipeBottom;
  float bottomPipeTop;
  
  for (int i = 0; i < pipes.size(); i++) {
    //grabs each pipe, and sets the variables to its left, right, top, bottom hitbox locations
    pipeLeftSide = pipes.get(i).position.x - 39;
    pipeRightSide = pipes.get(i).position.x + 39;
    topPipeBottom = pipes.get(i).position.y - 110;
    bottomPipeTop = pipes.get(i).position.y + 110;

    //checks if bird hit pipes and kills it if so
    if (bird.position.x + 5 > pipeLeftSide && bird.position.x -5 < pipeRightSide) {
      if (bird.position.y - 5 < topPipeBottom || bird.position.y + 5 > bottomPipeTop) {
        killBird();
      }
    }
  }
  //checks if bird hit ground and kills it if so
  if (bird.position.y + 4 > 783) {
    killBird();
  }
}

//kills and launches bird
void killBird() {
  //kills bird
  bird.dead = true;
  //launches the bird as the screen stops to simulate horizontal momentum
  bird.velocity.add(4, -7);
  //hit sound effect
  sfx_hit.play();
  //death tune sound effect
  sfx_die.play();
}

//adds score and updates highscore
void addScore() {
  score++;
  if (score > highScore) {
    highScore = score;
  }
  //plays point gained sound
  sfx_point.play();
}

//shows main UI before game starts
void mainUi() {
  if (!gameStart) {
    //holds the bird in place and plays an small animation
    bird.position.set(width/5, height/2);
    bird.velocity.set(0, sin(frameCount/10.0)*4);
    
    //shows highscore, logo, get ready text(with bobbing animation), and tutorial image(with bobbing animation)
    image(logo, width/2, height/5, 267, 72);
    image(getReady, width/2, height/3 + sin(frameCount/20.0)*4, 276, 75);
    image(tutorial, width/2, height/1.4 + sin(frameCount/20.0)*4, 171, 150);
    text("High Score: " + highScore, width/2, height/10);
  }
}

//displays different background depending if its day or night
void displayBackground() {
  if (day) {
    image(backgroundDay, width/2, height/2, width, height);
  } else {
    image(backgroundNight, width/2, height/2, width, height);
  }
}

//displays two ground sprites
void displayGround() {
  image(ground, groundPositionX, height/1.1, width, 180);
  image(ground, groundPositionX2, height/1.1, width, 180);
}

//moves both groud sprites to simulate movement - they "leap frog" positions and are reused
void moveGround() {
  //moves ground sprites depending on velocity
  groundPositionX -= groundVelocityX;
  groundPositionX2 -= groundVelocityX;
  
  //when a ground is moving off screen, teleports it to the begining so it can be reused
  if (groundPositionX <= -width/2) {
    groundPositionX = groundPositionX2 + width;
  }
  if (groundPositionX2 <= -width/2) {
    groundPositionX2 = groundPositionX + width;
  }
}

//ends the game when bird is dead
void gameOver() {
  if (bird.dead) {
    //displays game over image
    image(gameOver, width/2, height/3, 288, 63);
    
    //starts timer for how long to hold death screen before reset
    if (!gameOverTimerStarted) {
      gameOverTimer = millis();
      gameOverTimerStarted = true;
    }
    
    //restarts when timer is up
    if (millis() - gameOverTimer >= 1000) {
      restart();
      gameOverTimerStarted = false;
    }
  }
}

//spawns a new pipe every 70 frames at a random height while the game is running
void spawn_pipes() {
  if (frameCount % 70 == 0 && gameStart) {
    pipes.add(new Pipes(width * 1.5, random(height/5, height/1.7)));
  }
}

//when mouse or key pressed, makes the bird flap and starts the game if in the main menu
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
