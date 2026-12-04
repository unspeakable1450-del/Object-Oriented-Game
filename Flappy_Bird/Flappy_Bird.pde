//Object Oriented Game: Flappy Bird
//By: Christian Vranic
//Date: 26/12/06
//Art assets from Superjustinbros at "https://www.spriters-resource.com"

Bird bird;
ArrayList <Pipes> pipes;

PImage ground;
float groundPositionX;
float groundPositionX2;
float groundVelocityX;

PImage gameOver;
PImage logo;
PImage getReady;
PImage tutorial;

boolean gameStart;

PImage backgroundDay;
PImage backgroundNight;
boolean day = true;

void setup() {
  size(540, 960);
  imageMode(CENTER);
  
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
  
  
  
  //We did not cover this function in class, but it makes the game look better. Comment out before grading if need be.
  //Source: https://processing.org/reference/noSmooth_.html
  noSmooth();
  
  restart();
}

void draw() {
  displayBackground();
  
  spawn_pipes();
  
  bird.display();
  bird.move();
  
  for(int i = 0; i < pipes.size(); i++){
    pipes.get(i).display();
    pipes.get(i).move();
  }

  
  displayGround();
  mainUi();
  gameOver();
  
}

void restart() {
  bird.dead = false;
  gameStart = false;
  
  day = true;
  if (random(0,3) <= 1){
    day = false;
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
  image(backgroundNight, width/2, height/2, width, height);
  if (day){
    image(backgroundDay, width/2, height/2, width, height);
  } 
}

void displayGround() {
  groundPositionX -= groundVelocityX;
  groundPositionX2 -= groundVelocityX;
  
  image(ground, groundPositionX, height/1.1, width, 180);
  image(ground, groundPositionX2, height/1.1, width, 180);
  
  if (groundPositionX <= -width/2) {
  groundPositionX = groundPositionX2 + width;
  }
  
  if (groundPositionX2 <= -width/2) {
  groundPositionX2 = groundPositionX + width;
  }
}

void gameOver(){
  if (bird.dead){
    image(gameOver, width/2, height/3, 288, 63);
  }
}

void spawn_pipes(){
  if (frameCount % 70 == 0 && gameStart) {
    pipes.add(new Pipes(width * 1.5, random(height/5, height/1.7)));
  }
}

void mousePressed() {
  bird.clicked();
  
  gameStart = true;
  
  if (bird.dead){
    restart();
  }
}
