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
  
}

void restart() {
  if (random(1,3) <= 1){
    day = false;
  } else day = true;
}

void displayBackground() {
  if (day){
    image(backgroundDay, width/2, height/2, width, height);
  } else image(backgroundNight, width/2, height/2, width, height);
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

void spawn_pipes(){
  if (frameCount % 70 == 0) {
    pipes.add(new Pipes(width * 1.5, random(height/5, height/1.7)));
  }
}

void mousePressed() {
  bird.clicked();
  
}
