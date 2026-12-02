
//Object Oriented Game: Flappy Bird
//By: Christian Vranic
//Date: 26/12/06
//Art assets from Superjustinbros at "https://www.spriters-resource.com"

Bird bird;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  bird = new Bird(50, 200);
  
  //We did not cover this function in class, but it makes the game look better. Comment out before grading if need be.
  //Source: https://processing.org/reference/noSmooth_.html
  noSmooth();
  
}

void draw() {
  background(255);
  
  bird.display();
  bird.move();
}


void mousePressed() {
  bird.clicked();
}
