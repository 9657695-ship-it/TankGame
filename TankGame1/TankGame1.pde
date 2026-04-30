//Eric Kjerengtroen | Tue Apr 14 | Tank Game
PImage bg;
Tank fih;
ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();
ArrayList<Projectile> projectile = new ArrayList<Projectile>();
ArrayList<PowerUp> powerups = new ArrayList<PowerUp>();
int score;
Timer obsTimer, puTimer;

void setup() {
  size(1000, 1000);
  bg = loadImage("bg.jpg");
  fih = new Tank();
  // obstacles.add(new Obstacle(250, 250));
  // obstacles.add(new Obstacle(25, 400));
  //obstacles.add(new Obstacle(300, 30));
  score = 0;
  obsTimer = new Timer(1000);

  obsTimer.start();
  puTimer = new Timer(5000);
  puTimer.start();
}
void draw() {
  background(127);
  imageMode(CORNER);
  image(bg, 0, 0);
  // Add Timer to distribute obstacloes
  if (obsTimer.isFinished()) {
    obstacles.add(new Obstacle(-100, int(random(height))));
    obsTimer.start();
  }
  if (puTimer.isFinished()) {
    powerups.add(new PowerUp());
    puTimer.start();
  }



  //display and remove powerups
  for (int i = 0; i < powerups.size(); i++) {
    PowerUp pu = powerups.get(i);
    pu.display();
    pu.move();
   if(pu.reachedEdge()) {
   powerups.remove(pu);
   }
    if (pu.intersect(fih)) {
      if (pu.type == 'h') {
        fih.health = fih.health + 100;
        powerups.remove(pu);
      } else if (pu.type == 'a') {
        fih.laserCount = fih.laserCount + 100;
        powerups.remove(pu);
      } else if (pu.type == 't') {
        fih.turretCount = fih.turretCount + 1;
        powerups.remove(pu);
    }
  }
  }

  // Displaying obstacles
  for (int i = 0; i < obstacles.size(); i++) {
    Obstacle obs = obstacles.get(i);
    obs.display();
    obs.move();
    if (obs.reachedEdge()) {
      obstacles.remove(i);
    }
      score = score + 100;
      projectile.remove(i);
      obstacles.remove(i);
      continue;
    }
  
  // Displaying projectiles
  for (int i = 0; i < projectile.size(); i++) {
    Projectile p = projectile.get(i);
    p.display();
    p.move();
    println ("Objects in Memory:" + obstacles.size());
    println("Projectiles in Memory:" + obstacles.size());
  }
  fih.display();
  scorePanel();
  
}
void scorePanel() {
  fill(127, 127);
  rectMode(CENTER);
  noStroke();
  rect(width/2, 30, width, 60);
  fill(255);
  textSize(30);
  textAlign(CENTER);
  text("Score:" + score, width/2, 50);
  text("Health:" + fih.health, width/2-150, 50);
  text("Ammo:" + fih.laserCount, width/2+150, 50);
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
  if(fih.turretCount == 1) {
    projectile.add(new Projectile(fih.x, fih.y));
  }else if (fih.turretCount == 2){
  projectile.add(new Projectile(fih.x, fih.y));
  projectile.add(new Projectile(fih.x, fih.y));
  }
  
}
