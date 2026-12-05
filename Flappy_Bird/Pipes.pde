class Pipes {

  PVector position;
  float velocity;
  PImage pipeTop;
  PImage pipeBottom;
  boolean collectedPoint;
  
  
  Pipes(float x, float y) {

    pipeTop = loadImage("pipe_top.png");
    pipeBottom = loadImage("pipe_bottom.png");
    
    collectedPoint = false;
    
    position = new PVector(x, y);
    velocity = 4;
  }

  void move() {
    position.x -= velocity;
  }
  void display() {

    image(pipeTop, position.x, position.y - 350, 78, 480);
    image(pipeBottom, position.x, position.y + 350, 78, 480);
  }
  void checkPosition() {
    if (position.x <= width/5 && !collectedPoint){
      collectedPoint = true;
      addScore();
    }
  }
}
