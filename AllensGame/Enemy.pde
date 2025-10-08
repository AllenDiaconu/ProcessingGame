class Enemy {
  float x, y, health, speed;
  Enemy(float x, float y, float health, float speed) {
    this.x = x;
    this.y = y;
    this.health = health;
    this.speed = speed;
    img_blueEnemyRight = loadImage("EnemyBlueRight.png");
    img_blueEnemyLeft = loadImage("EnemyBlueLeft.png");
  }
  void display() {
    pushMatrix();
    imageMode(CENTER);
    translate(x, y);
    float dx = player1.x - x;
    if (dx >= 0) {
      image(img_blueEnemyRight, 0, 0);
    } else {
      image(img_blueEnemyLeft, 0, 0);
    }
    popMatrix();
  }
  void move(float targetX, float targetY) {
    float dx = targetX - x, dy = targetY - y, distance = sqrt(dx*dx + dy*dy);
    if (distance > 0) {
      float moveX = (dx / distance) * speed, moveY = (dy / distance) * speed;
      x += moveX;
      y += moveY;
    }
  }
}
