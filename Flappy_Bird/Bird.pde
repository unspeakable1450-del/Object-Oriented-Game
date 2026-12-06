//BIRD CLASS - A bird that falls and jumps on mouse click
class Bird {
  //variable declarations for:
  //bird sprites and bird framecounter
  PImage birdFrames[];
  int birdFrame;
  
  //bird position and movement
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  //bird death state
  boolean dead;
  
  //constructor
  Bird(float x, float y) {
    //bird wing flapping array initalization
    birdFrames = new PImage[3];
    
    //bird wing frame initalization
    birdFrames[0] = loadImage("bird_flap_1.png");
    birdFrames[1] = loadImage("bird_flap_2.png");
    birdFrames[2] = loadImage("bird_flap_3.png");
    
    //bird position and movement vector initalization
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0.3);
    
    //bird life state initalization
    dead = false;
  }
  
  //move bird
  void move() {
    //adds velocity vectors into position vectors, and acceleration vectors into velocity vectors
    position.add(velocity);
    velocity.add(acceleration);
  }

  void display() {
    //changes bird flap frames, loops back to the begining when it reaches the end
    if (frameCount % 10 == 0) {
      birdFrame = (birdFrame + 1) % birdFrames.length;
    }
    
    //pushMatrix for rotation
    pushMatrix();
    
    //moves canvas 0,0 to the birds position
    translate(position.x, position.y);
    
    if (!dead) {
      //rotates bird based on velocity to get a cool falling effect
      rotate(map(velocity.y, 10, -10, 0.5, -0.5));
    } else{
      //rotates the bird out of control on death to simulate a bird hitting and object
      rotate(frameCount/5.0);
    }
    
    //displays the bird depending on what frame its on
    image(birdFrames[birdFrame], 0, 0, 51, 36);
    
    //pop matrix returns to original settings
    popMatrix();
  }

  //on mouse or keyboard clicked(activated from main)
  void clicked() {
    //adds to the birds vertical velocity if not dead
    if (!dead) {
      velocity.y = -7;
      //play wing flap sound
      sfx_fly.play();
    }
  }
}
