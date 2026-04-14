class Tank{  
  int x,y,w,h,speed,health;
  PImage t1;
  
  // Constructor 
  Tank() {
  x = 200;
  y = 200;
  w = 200;
  h = 200;
  speed = 2;
  health = 100;
  t1 = loadImage("tank3.png");
  
  
  }
  void display() {
    imageMode(CENTER);
  image(t1,x,y);
  }
  
  
  
  
  void move() {
    x = x + speed;
 //   if(y<0){
//    y = height;
  //  }
  //  if(y>height){
    //y = 0;
  //  }
  //  if(x<0) {
   //   x = height;
  //  }
   // if(x>height){
  //  x = 0;
   // }
   
    
  //  if(key == RIGHT);{
  //  x = x + speed
 // }
 // else if (key == LEFT) {
  //x = x - speed
  }
}
