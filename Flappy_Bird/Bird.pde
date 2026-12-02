class Bird {
  
  PImage birdSprite;
  PVector position;
  PVector velocity;
  PVector acceleration;


  Bird(float x, float y){
    birdSprite = loadImage("bird_flap_1.png");
    position = new PVector(x, y);
    velocity = new PVector(0,0);
    acceleration = new PVector(0, 0.25);
  }
  
  void move(){
    position.add(velocity);
    velocity.add(acceleration);
    
  }
  
  void display(){
    image(birdSprite, position.x, position.y, 51, 36);

  }
  
  
  void clicked(){
    velocity.y = -5.5;
  }
}
