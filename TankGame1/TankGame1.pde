//Eric Kjerengtroen | Tue Apr 14 | Tank Game
PImage bg;
Tank fih;

void setup() {
size(1000,1000);
bg = loadImage("bg.jpg");
fih = new Tank();
}
void draw() {
background(127);
imageMode(CORNER);
image(bg,0,0);
fih.display();
}

void keyPressed() {
{
  fih.move();
  }
}
