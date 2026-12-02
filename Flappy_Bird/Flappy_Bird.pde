
//Object Oriented Game: Flappy Bird
//By: Christian Vranic
//Date: 26/12/06
//Art assets from Superjustinbros at "https://www.spriters-resource.com"

Bird bird;

PImage backgroundDay;
PImage backgroundNight;

boolean day = true;

void setup() {
  size(540, 960);
  imageMode(CENTER);
  
  bird = new Bird(50, height/2);
  backgroundDay = loadImage("background_day.png");
  backgroundNight = loadImage("background_night.png");
  
  //We did not cover this function in class, but it makes the game look better. Comment out before grading if need be.
  //Source: https://processing.org/reference/noSmooth_.html
  noSmooth();
  restart();
}

void draw() {
  displayBackground();
  
  bird.display();
  bird.move();
  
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


void mousePressed() {
  bird.clicked();
  restart();
}
