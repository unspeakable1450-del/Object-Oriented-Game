//PIPES CLASS - Two spaced apart pipes, one facing up and the other down
class Pipes {
  //variable declarations for:
  //pipes position and velocity
  PVector position;
  float velocity;
  
  //images for both pipes
  PImage pipeTop;
  PImage pipeBottom;
  
  //if set of pipes collected points yet
  boolean collectedPoint;

  //constructor
  Pipes(float x, float y) {
    
    //initalize position and velocity
    position = new PVector(x, y);
    velocity = 4;
    
    //initalize both pipe images
    pipeTop = loadImage("pipe_top.png");
    pipeBottom = loadImage("pipe_bottom.png");
    
    //point collected initalization
    collectedPoint = false;
  }
  
  //move pipes
  void move() {
    position.x -= velocity;
  }
  
  //display both pipes
  void display() {
    image(pipeTop, position.x, position.y - 350, 78, 480);
    image(pipeBottom, position.x, position.y + 350, 78, 480);
  }
  
  //checks if pipes should collect point or despawn
  void checkPosition() {
    //collect point when bird passes
    if (position.x <= width/5 && !collectedPoint) {
      collectedPoint = true;
      addScore();
    }
    
    //despawn pipes from the array if off screen to prevent preformance issues
    if (position.x <= -width && pipes.size()>0) {
      pipes.remove(0);
    }
  }
}
