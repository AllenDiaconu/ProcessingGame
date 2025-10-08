class Fireball {
  float x, y, directionX, directionY, speed = 20;
  Fireball(float x, float y, float targetX, float targetY) {
    this.x = x;
    this.y = y;
    float dx = targetX - x, dy = targetY - y, length = sqrt((dx*dx) + (dy*dy));
    if (length != 0) {
      directionX = dx / length;
      directionY = dy / length;
    }
    img_fireball = loadImage("fireBall.png");
  }
  void display() {
    pushMatrix();
    imageMode(CENTER);
    translate(x, y);
    image(img_fireball, 0, 0);
    popMatrix();
  }
  void move() {
    x += directionX * speed;
    y += directionY * speed;
  }
}
