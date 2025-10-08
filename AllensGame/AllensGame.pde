PImage img_blueEnemyRight, img_blueEnemyLeft;
PImage img_fireball;
PImage img_characterFront, img_characterBack, img_characterLeft, img_characterRight;
PImage img_background;
boolean wPressed = false, aPressed = false, sPressed = false, dPressed = false;
ArrayList<Enemy> enemies = new ArrayList<>();
ArrayList<Fireball> fireballs = new ArrayList<>();
int lastSpawnTime = 0, spawnInterval = 500, score = 0;
boolean gameOver = false, gameStarted = false;
Player player1;
void setup() {
  print("w, a, s, d to move around.\nMouse and mouse buttons to aim and shoot fireballs.\nDont get hit to survive.\nTry to get the highest score you can.\n");
  //size(1920, 1080, P2D);
  fullScreen(P2D);
  img_background = loadImage("GGCBear.png");
  img_blueEnemyRight= loadImage("EnemyBlueRight.png"); 
  img_blueEnemyLeft= loadImage("EnemyBlueLeft.png");
  img_fireball= loadImage("fireBall.png");
  img_characterFront= loadImage("Front.png"); 
  img_characterBack= loadImage("Back.png"); 
  img_characterLeft= loadImage("Left.png"); 
  img_characterRight= loadImage("Right.png");
  background(255);
  player1 = new Player(0, 0, 3, 4);
}
void draw() {
  if (!gameStarted) {
    textSize(64);
    fill(0, 0, 0);
    textAlign(CENTER, CENTER);
    text("Press Space to Start", width/2, height/2);
    textAlign(LEFT);
    return;
  }
  background(255);
  pushMatrix();
  translate(width/2, height/2);
  imageMode(CENTER);
  image(img_background, 0, 0);
  if (!gameOver) {
    player1.move();
    player1.display();
    for (int i = fireballs.size() - 1; i >= 0; i--) {
      Fireball fireball = fireballs.get(i);
      fireball.move();
      fireball.display();
    }
    if (millis() - lastSpawnTime >= spawnInterval) {
      float spawnX = random(-width/2, width/2), spawnY = random(-height/2, height/2);
      if (abs(spawnX) < width/4) spawnX = spawnX < 0 ? -width/2 : width/2;
      if (abs(spawnY) < height/4) spawnY = spawnY < 0 ? -height/2 : height/2;
      enemies.add(new Enemy(spawnX, spawnY, 50, 3));
      lastSpawnTime = millis();
    }
    for (int i = enemies.size() - 1; i >= 0; i--) {
      Enemy enemy = enemies.get(i);
      enemy.move(player1.x, player1.y);
      enemy.display();
      for (int j = fireballs.size() - 1; j >= 0; j--) {
        Fireball fireball = fireballs.get(j);
        float dist = dist(fireball.x, fireball.y, enemy.x, enemy.y);
        if (dist < 20) {
          enemies.remove(i);
          fireballs.remove(j);
          score += 10;
          break;
        }
      }
      float playerDist = dist(enemy.x, enemy.y, player1.x, player1.y);
      if (playerDist < 50) {
        player1.hearts--;
        enemies.remove(i);
        if (player1.hearts <= 0) {
          gameOver = true;
          println("Score: "+score);
        }
      }
    }
  }
  popMatrix();
  textSize(32);
  fill(255, 0, 0);
  text("Hearts: " + player1.hearts, 10, 40);
  text("Score: " + score, 10, 80);
  if (gameOver) {
    textSize(64);
    fill(255, 0, 0);
    textAlign(CENTER, CENTER);
    text("Game Over", width/2, height/2);
    textSize(32);
    text("Final Score: " + score, width/2, height/2 + 50);
    text("Press R to Restart", width/2, height/2 + 100);
    textAlign(LEFT);
  }
}
void keyPressed() {
  if (key == 'w') wPressed = true;
  if (key == 's') sPressed = true;
  if (key == 'a') aPressed = true;
  if (key == 'd') dPressed = true;
  if (key == ' ' && !gameStarted) {
    gameStarted = true;
    lastSpawnTime = millis();
  }
  if (gameOver && (key == 'r' || key == 'R')) {
    player1 = new Player(0, 0, 3, 4);
    enemies.clear();
    fireballs.clear();
    lastSpawnTime = millis();
    gameOver = false;
    gameStarted = false;
    score = 0;
  }
}
void keyReleased() {
  if (key == 'w') wPressed = false;
  if (key == 's') sPressed = false;
  if (key == 'a') aPressed = false;
  if (key == 'd') dPressed = false;
}
void mousePressed() {
  if (gameStarted && !gameOver) {
    player1.shootFireball();
  }
}
