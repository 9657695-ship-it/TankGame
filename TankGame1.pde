//Eric Kjerengtroen | Tue Apr 14 | Tank Game
PImage bg;
Tank fih;
ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();
ArrayList<Projectile> projectile = new ArrayList<Projectile>();

int score;

void setup() {
  size(1000, 1000);
  bg = loadImage("bg.jpg");
  fih = new Tank();
  obstacles.add(new Obstacle(250, 250));
  obstacles.add(new Obstacle(25, 400));
  obstacles.add(new Obstacle(300, 30));
  score = 0;
}
void draw() {
  background(127);
  imageMode(CORNER);
  image(bg, 0, 0);
  fih.display();
  // Displaying obstacles
  for (int i = 0; i < obstacles.size(); i++) {
    Obstacle obs = obstacles.get(i);
    obs.display();
    obs.move();
  }
    // Displaying projectiles
  for (int i = 0; i < projectile.size(); i++) {
    Projectile p = projectile.get(i);
    p.display();
    p.move();
  }
  fih.display();
  scorePanel();
}

void scorePanel() {
  fill(127,127);
  rectMode(CENTER);
  rect(width/2,30,width,60);
  fill(255);
  textSize(30);
  textAlign(CENTER);
  text("Score:" + score ,width/2,50);
}

void keyPressed() {
  if (key == 'w') {
    fih.move('w');
  } else if (key == 's') {
    fih.move('s');
  } else if (key == 'd') {
    fih.move('d');
  } else if (key == 'a') {
    fih.move('a');
  }
}

void mousePressed() {
  projectile.add(new Projectile(fih.x,fih.y));
}
