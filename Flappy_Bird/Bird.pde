class Bird {
  
  PImage birdFrames[];
  int birdFrame;
  
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  boolean dead;
  
  Bird(float x, float y){
    birdFrames = new PImage[3];
    
    birdFrames[0] = loadImage("bird_flap_1.png");
    birdFrames[1] = loadImage("bird_flap_2.png");
    birdFrames[2] = loadImage("bird_flap_3.png");
    
    position = new PVector(x, y);
    velocity = new PVector(0,0);
    acceleration = new PVector(0, 0.25);
    
    dead = false;
  }
  
  void move(){
    position.add(velocity);
    velocity.add(acceleration);
    
  }
  
  void display(){
    
    if (frameCount % 10 == 0) {
      birdFrame = (birdFrame + 1) % birdFrames.length;
    }
    
    pushMatrix();
    translate(position.x, position.y);
    if (!dead) {
      rotate(map(velocity.y, 10, -10, 0.5, -0.5));
      image(birdFrames[birdFrame], 0, 0, 51, 36);
    } else
      rotate(frameCount/5.0);
      image(birdFrames[birdFrame], 0, 0, 51, 36);
    popMatrix();
  }
  
  
  void clicked(){
    if (!dead){
      velocity.y = -5.5;
    }
  }
}
